Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I3XP4-0004ju-9z
	for mharc-grub-devel@gnu.org; Wed, 27 Jun 2007 09:17:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I3XP2-0004jd-6o
	for grub-devel@gnu.org; Wed, 27 Jun 2007 09:17:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I3XOz-0004jL-N6
	for grub-devel@gnu.org; Wed, 27 Jun 2007 09:17:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I3XOz-0004jI-Eb
	for grub-devel@gnu.org; Wed, 27 Jun 2007 09:17:45 -0400
Received: from nz-out-0506.google.com ([64.233.162.228])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <dr.khaled.hosny@gmail.com>) id 1I3XOz-0004i3-5g
	for grub-devel@gnu.org; Wed, 27 Jun 2007 09:17:45 -0400
Received: by nz-out-0506.google.com with SMTP id q3so139012nzb
	for <grub-devel@gnu.org>; Wed, 27 Jun 2007 06:17:44 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:sender:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references:x-google-sender-auth;
	b=eRx58Bib6s1RvR6RZlWxiOsFkQRUgCDLiwTBM10KnrdJ2tzLs4vnVLZpoxsAn1B0oP3E1AoPa4obacimiAB3g8GUR8OGMuGgXwaRToWcx3Ctv5tUkUv1dDzFCf2ABaJQmnfK0c2hxrVLOtm8RTpu5VHsMe5ZyOSVrlSn2924b+g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:sender:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references:x-google-sender-auth;
	b=WdbJjZ+z7cmkMWXSreNZa0Q513MFpfua34JluEGMTw3q883H+eadgKrx63wyXiXI6byHjCDhd9C0rBPh/AUNcKKumelGFipKNkX4Qy4FRjbOfww19nkG/2s2Y2KBAkANjYOcekiJelzKOIC4wh+GcI4KaHZzSosYERfNIxUL32s=
Received: by 10.115.55.1 with SMTP id h1mr478056wak.1182950263968;
	Wed, 27 Jun 2007 06:17:43 -0700 (PDT)
Received: by 10.114.120.14 with HTTP; Wed, 27 Jun 2007 06:17:43 -0700 (PDT)
Message-ID: <a5a1faa10706270617i1b61e721ka05c587cdfe56fe7@mail.gmail.com>
Date: Wed, 27 Jun 2007 16:17:43 +0300
From: "Khaled Hosny" <khaledhosny@eglug.org>
Sender: dr.khaled.hosny@gmail.com
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87bqf2sk76.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <511f47f50706260921o7c2b99c8nd277ce492da6c984@mail.gmail.com>
	<87bqf2sk76.fsf@xs4all.nl>
X-Google-Sender-Auth: bcc630c0b21b1207
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: GRUB 2 documentation
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 27 Jun 2007 13:17:48 -0000

On 6/26/07, Marco Gerards <mgerards@xs4all.nl> wrote:
> shirish <shirishag75@gmail.com> writes:
>
> Hi,
>
> >      I see this bug
> > http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=333516 about
> > documentation , what is the status of that, we are waiting for grub 2
> > to hit stable before the documentation is written or what?
>
> Well, you can't write 100% accurate documentation now, but GRUB 2 will
> never be finished (as in: software is never finished), so you do not
> have to wait.  Better start now and improve as we go along.
>
> Did you read the texinfo documentation from GRUB Legacy?  This is the
> quality I am hoping for.  So not a manpage, but good documentation
> that explains all features, etc.
>
> Really, documentation is as important as the code itself.  I would
> become really happy if you would be willing to work on this.  You
> don't need many technical skills and there are enough people around
> who are willing to help you, when questions arise.
>
> Do you want to work on this?  It is a big job, but you can learn a lot
> from this.
>
> --
> Marco

I'd like to work on this, any idea where to begin? should I start with
grub legacy documentation and update/remove/add information to match
that of grub2 or should I start from scratch?

-- 
Khaled Hosny

Egyptian GNU/Linux user
Member of Arabeyes team [www.arabeyes.org]
My Blog: [www.khaledhosny.org]

Support Free Knowledge [ar.wikipedia.org]


