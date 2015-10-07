Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zk5Hy-0006kG-Ox
	for mharc-grub-devel@gnu.org; Thu, 08 Oct 2015 03:06:54 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50561)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZjkFU-0006bd-EI
	for grub-devel@gnu.org; Wed, 07 Oct 2015 04:39:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZjkFO-0007D5-Fb
	for grub-devel@gnu.org; Wed, 07 Oct 2015 04:38:56 -0400
Received: from mail-vk0-x22e.google.com ([2607:f8b0:400c:c05::22e]:34806)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZjkFO-0007Cm-Bl
	for grub-devel@gnu.org; Wed, 07 Oct 2015 04:38:50 -0400
Received: by vkat63 with SMTP id t63so6403946vka.1
	for <grub-devel@gnu.org>; Wed, 07 Oct 2015 01:38:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=GH5iiQJku7pSJ9zzew82O40Wu8EYjNl148XfJmd6oXQ=;
	b=YBrnGqRHzGLyCY8EXgQLMl/IEwTRPSRvWZY6xkhX8V4MWQgAIK+vS7qA/zAEkW6WE3
	tYLpZPKsgwvIyto7ejLDohroeLpWw7kKfeLDfwrNKVSZ3zg5UgDVXnxbHhXb4ds8DHoS
	VkFYgt+XoX9HXLNNAPm2oJLo6meWs16TSqdWVrBHZyrB6XFNx+5skoi9RWwb8KUPp0fj
	isyoGTxocGqbP2EekczqyNdfqh0gHWCa/Nooe/mKcYzaS49NQVf44QEFjfFAGktMu1me
	QTEf5QMG46ANs9wgp/wUD5GGTHlKQgFM3LSmbQOwO4OBI0zxAD0sQq9GfTvXdy39qx91
	FG7g==
MIME-Version: 1.0
X-Received: by 10.31.33.134 with SMTP id h128mr25708785vkh.138.1444207130055; 
	Wed, 07 Oct 2015 01:38:50 -0700 (PDT)
Received: by 10.103.80.27 with HTTP; Wed, 7 Oct 2015 01:38:50 -0700 (PDT)
In-Reply-To: <CAKcyEGr2xpMndhZhZsDMmU6eJLW4BSE5z5=hu6F5MDqR6Y608g@mail.gmail.com>
References: <CAKcyEGr2xpMndhZhZsDMmU6eJLW4BSE5z5=hu6F5MDqR6Y608g@mail.gmail.com>
Date: Wed, 7 Oct 2015 11:38:50 +0300
Message-ID: <CAA91j0UuZ1b1xBi4CzHGzZcpt22qQsTf=2uVkYbpjSgWtdZinQ@mail.gmail.com>
Subject: Re: cpuid -p
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c05::22e
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 07 Oct 2015 08:39:00 -0000

On Wed, Oct 7, 2015 at 1:00 AM, Ben Hildred <42656e@gmail.com> wrote:
> The most recent documentation on the cpuid call says that it only supports
> the -l option. I have a use case for detecting pae. Has anyone else had need
> for detecting pae? is the -p option the best option for pae detection (new
> code needed)? Do we want to maintain the current behavior for no options?
>

Current GIT supports "cpuid -p", it is just missing in help
output/documentation. Patches are welcome.

