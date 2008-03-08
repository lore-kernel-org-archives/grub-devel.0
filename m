Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JY2LI-00069K-8M
	for mharc-grub-devel@gnu.org; Sat, 08 Mar 2008 11:56:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JY2LG-00068u-TA
	for grub-devel@gnu.org; Sat, 08 Mar 2008 11:56:14 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JY2LF-00068a-MS
	for grub-devel@gnu.org; Sat, 08 Mar 2008 11:56:14 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JY2LF-00068X-HN
	for grub-devel@gnu.org; Sat, 08 Mar 2008 11:56:13 -0500
Received: from ti-out-0910.google.com ([209.85.142.187])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JY2LD-0001tu-Sl
	for grub-devel@gnu.org; Sat, 08 Mar 2008 11:56:13 -0500
Received: by ti-out-0910.google.com with SMTP id a20so682989tia.10
	for <grub-devel@gnu.org>; Sat, 08 Mar 2008 08:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=LcisvQy/Xdwp46mkCqCzfgzxadJrZQ6i6ArAQJ7oCXU=;
	b=Y4wDTG6Xne1ojvzgWXt8vzYB03jjL0OlHIMNDZ/nCc7IX8ZA3jiudXsEwtLy9yJ0rkvSt5fCsK/y3qWrkDXTgxsfyJtvaM2DnXUg8SEHGxRFrrjhCB8QNCpY0QMhwMjSlRT850qCuMGOFx6Q9DixMru22nFQATtIFuFwKYdXqN4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=RKXY/Di+s9zEbpnaHxMKUOrh3KjioaSsdG7CL33eiR34ojbe4fmO8p5csME4wFfxXfmnZuUL2VhiDGsU61l+1ybYH3OVF/G4kTS3zhGAlVBIds8J2SWrwbX3floPrHMPOP9lOJ4MvkelCjpSthhxZx1xIrXo2b15805x1A/Ye3g=
Received: by 10.110.47.7 with SMTP id u7mr739998tiu.58.1204995370031;
	Sat, 08 Mar 2008 08:56:10 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Sat, 8 Mar 2008 08:56:09 -0800 (PST)
Message-ID: <ca0f59980803080856u3ea5846dqde5924855dff2391@mail.gmail.com>
Date: Sun, 9 Mar 2008 00:56:09 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87y78trz35.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <200803070011.09384.okuji@enbug.org> <87bq5ptqss.fsf@xs4all.nl>
	<ca0f59980803080639t185b16bdo2d097c762cd68aae@mail.gmail.com>
	<87y78trz35.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: summer of code 2008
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
X-List-Received-Date: Sat, 08 Mar 2008 16:56:15 -0000

On Sat, Mar 8, 2008 at 11:54 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
>
> Bean <bean123ch@gmail.com> writes:
>
>  > On Sat, Mar 8, 2008 at 7:10 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
>  >> "Yoshinori K. Okuji" <okuji@enbug.org> writes:
>  >>
>  >>  > FYI, if we want to participate the Google Summer of Code as a part of the GNU
>  >>  > Project, we must provide information now or soon. The question is not about
>  >>  > ideas for students, but who wants to be the mentor. If you are willing to do,
>  >>  > let me know.
>  >>
>  >>  Unfortunately, I cannot be a mentor because I want to participate as a
>  >>  student.  So most likely you will see an application from me for
>  >>  networking, USB or whatever ;-)
>  >
>  > that's great, network support for grub2 is really important.
>  >
>  > maybe i can work on fancy menu or improved scripting engine.
>
>  Do you want to participate as a student or as a mentor?
>
>  For scripting I have several ideas.  I once sent an email about my
>  ideas to the list.  I guess we can discuss this to come up with a
>  better design.

perhaps as student, i'd like to write some code.

about scripting ideas, can you give me a link to your original post ?

-- 
Bean


