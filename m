Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ICPPi-00067v-55
	for mharc-grub-devel@gnu.org; Sat, 21 Jul 2007 20:35:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ICPPg-00067p-Ot
	for grub-devel@gnu.org; Sat, 21 Jul 2007 20:35:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ICPPe-00067d-M6
	for grub-devel@gnu.org; Sat, 21 Jul 2007 20:35:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ICPPe-00067a-GJ
	for grub-devel@gnu.org; Sat, 21 Jul 2007 20:35:06 -0400
Received: from nf-out-0910.google.com ([64.233.182.190])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1ICPPe-0006a7-4x
	for grub-devel@gnu.org; Sat, 21 Jul 2007 20:35:06 -0400
Received: by nf-out-0910.google.com with SMTP id f5so87356nfh
	for <grub-devel@gnu.org>; Sat, 21 Jul 2007 17:35:04 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=RXtc44Zsv6bBcPgmapMaCsYl39HWhPVNH2FScAlBub4LtzADGnXA3WofhBpQ2zEUxONPHxGEK2CnHVBv/0KgwatONeIC1t5yX2G1gZYpSn/S+3GqIpwdYdvOF2sd+4oHb6wDwAc1PKrzV4DgPVnG1lBCE6/qNi0FiqFVuzHnkZU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Oe45HCrcwIPAn0Bcz7XWrG3R9ZPri1tWYuqbvgC7dc0zmEulR5dQDnEsTBjhO+f5Fi+AXNdwWt8v+kZVYinMk/QTp2uLGOsF6eD80OEAU353jwdSPvkyuOGhWCxamESiGsqHOXSQUvjP5OvD5ZctCVJYof2paHIz2XEiPFNjy1g=
Received: by 10.86.68.16 with SMTP id q16mr1418613fga.1185064504776;
	Sat, 21 Jul 2007 17:35:04 -0700 (PDT)
Received: by 10.86.91.3 with HTTP; Sat, 21 Jul 2007 17:35:04 -0700 (PDT)
Message-ID: <8c0c43de0707211735x22e98311y3100a169874b1fbd@mail.gmail.com>
Date: Sat, 21 Jul 2007 20:35:04 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200707220138.31276.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <200707042140.15118.okuji@enbug.org>
	<200707141502.52528.okuji@enbug.org>
	<200707220138.31276.okuji@enbug.org>
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: GPL version 3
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
X-List-Received-Date: Sun, 22 Jul 2007 00:35:08 -0000

So I assume all future patches will need to have their copyright
notices changed, correct?


On 21/07/07, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> On Saturday 14 July 2007 15:02, Yoshinori K. Okuji wrote:
> > Thank you for your replies. As my time is limited, I don't reply to
> > individual messages, but I have read all of them. In my understanding, all
> > long-term contributors have agreed (or not replied) for GPLv3, so, as an
> > official representative of the GNU project, I conclude that we should
> > migrate to GPLv3.
> >
> > So GRUB 2 will be licensed under GPLv3. I keep GRUB Legacy as it is under
> > GPLv2. (Anyway, I am not planning to release any new version of GRUB
> > Legacy.)
>
> So I have modified all the copyright notices, and now GRUB 2 is under GPLv3.
> I
> will make a new release in next weekend, if everything looks good.
>
> Okuji
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


-- 
Alex Roman <alex.roman@gmail.com>


