from django.shortcuts import render, redirect, get_object_or_404
from .models import Poll, Choice

def poll_list(request):
    polls = Poll.objects.all().order_by('-created_at')
    return render(request, 'polls/poll_list.html', {'polls': polls})

def poll_detail(request, poll_id):
    poll = get_object_or_404(Poll, id=poll_id)
    return render(request, 'polls/poll_detail.html', {'poll': poll})

def vote(request, poll_id):
    choice_id = request.POST.get('choice')
    choice = get_object_or_404(Choice, id=choice_id)
    choice.votes += 1
    choice.save()
    return redirect('poll_detail', poll_id=poll_id)

def create_poll(request):
    if request.method == 'POST':
        question = request.POST.get('question')
        choices = request.POST.getlist('choices')

        poll = Poll.objects.create(question=question)
        for text in choices:
            if text.strip():
                Choice.objects.create(poll=poll, text=text)

        return redirect('poll_list')

    return render(request, 'polls/create_poll.html')
