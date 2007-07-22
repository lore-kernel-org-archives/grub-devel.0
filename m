Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ICj8J-0004B3-3c
	for mharc-grub-devel@gnu.org; Sun, 22 Jul 2007 17:38:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ICj8G-0004Aw-VZ
	for grub-devel@gnu.org; Sun, 22 Jul 2007 17:38:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ICj8C-0004Ak-QD
	for grub-devel@gnu.org; Sun, 22 Jul 2007 17:38:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ICj8C-0004Ah-Nh
	for grub-devel@gnu.org; Sun, 22 Jul 2007 17:38:24 -0400
Received: from nf-out-0910.google.com ([64.233.182.190])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1ICj8C-0001PV-Aa
	for grub-devel@gnu.org; Sun, 22 Jul 2007 17:38:24 -0400
Received: by nf-out-0910.google.com with SMTP id f5so106390nfh
	for <grub-devel@gnu.org>; Sun, 22 Jul 2007 14:38:15 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=fVukY9PzBVcPo072eEB1QOC8TghGKazwJp9mMxpmfoRSKk9Mt58sQ87BZFS2RymTZruEPGwcS0H9u/Z3fURVzQLiAMAFD06QRn/AK0Th0+gV2cLp0mvcJJKWUb+TgeH0izfSiNniCWdWCeQrQlW0tOfK86hDe5C1HqLZiiof34E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=F6GhihjydPLUFcnotLktnHJDQv37jgPTfryzyqvLE0H4ikO/N3QilO6sfmpmgOM1TS1dSmxaVLAn2yGY1acxosV3IfrzQpUFdTlAhH56Nh0tJhUW6+rJPeam2nL3DUe9QzVEBmCMJck+fxvnTh+iK+TIFIDkGp2pbUMX2Fud3JA=
Received: by 10.86.77.5 with SMTP id z5mr2014185fga.1185140294933;
	Sun, 22 Jul 2007 14:38:14 -0700 (PDT)
Received: by 10.86.91.3 with HTTP; Sun, 22 Jul 2007 14:38:14 -0700 (PDT)
Message-ID: <8c0c43de0707221438o11d55a5djf46034a0d096cdd8@mail.gmail.com>
Date: Sun, 22 Jul 2007 17:38:14 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87vecceehd.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <8c0c43de0707061457g5da7175cjf7720722f0547cd0@mail.gmail.com>
	<87vecceehd.fsf@xs4all.nl>
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: Timed wait/sleep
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
X-List-Received-Date: Sun, 22 Jul 2007 21:38:29 -0000

- Original message -
"Alex Roman" <alex.roman@gmail.com> writes: Hi, Not yet...

Sorry, what do you mean by busy waiting?

Thanks


Alex

On 22/07/07, Marco Gerards <mgerards@xs4all.nl> wrote:
> "Alex Roman" <alex.roman@gmail.com> writes:
>
> Hi,
>
> > Is there any mechanism to wait/sleep for a specified time in GRUB?
>
> Not yet.  I will also need this for networking.  Actually, we can do
> still in this idle time.  I will get back on this.
>
> You can read the time in milliseconds, IIRC.  You can use that to
> check in a loop.  But please do not use busy waiting.  That will give
> problems with qemu, etc.
>
> --
> Marco
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


-- 
Alex Roman <alex.roman@gmail.com>


