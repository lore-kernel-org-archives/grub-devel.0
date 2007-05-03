Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HjbY7-0004VD-4T
	for mharc-grub-devel@gnu.org; Thu, 03 May 2007 09:40:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HjbY5-0004Ug-By
	for grub-devel@gnu.org; Thu, 03 May 2007 09:40:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HjbY4-0004UM-TK
	for grub-devel@gnu.org; Thu, 03 May 2007 09:40:45 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HjbY4-0004UH-KF
	for grub-devel@gnu.org; Thu, 03 May 2007 09:40:44 -0400
Received: from wx-out-0506.google.com ([66.249.82.233])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jyckcrl@gmail.com>) id 1HjbRX-0002G3-Ep
	for grub-devel@gnu.org; Thu, 03 May 2007 09:33:59 -0400
Received: by wx-out-0506.google.com with SMTP id s17so458270wxc
	for <grub-devel@gnu.org>; Thu, 03 May 2007 06:33:58 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=ev1Bt2VbPgOuXoDLD4M1wmirWz7Ptb1JKfjWH8kFwhY8WI6EkZblC2w4PXk1ktxvPHt2gkBg7+QxPstoRaIpCUXqzzME3Ryy6y/My6XynWnot1W2ka2wuwhmyhe2EwBETBQ5BUQQwQqVv40fb9+exRCTYeHhEeHWzI41VR8TywY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=NmBcCb/v9/5S6w52+3C+Djs/I8Oo+dMsqLhf5znVriGNrUMnu9ek0NmFcN6PGPGjismJz2aH8LRJSfZTlF7ACV36AY+vxbGZUm4ont3TnczpxbmrIMYc8KHdfpeJQxGxPcdtWQFcOtxQoCZ8Lx5P+UMVNq93VqhBTfYr9Yi+55Y=
Received: by 10.90.105.20 with SMTP id d20mr1695069agc.1178199238073;
	Thu, 03 May 2007 06:33:58 -0700 (PDT)
Received: by 10.90.100.11 with HTTP; Thu, 3 May 2007 06:33:57 -0700 (PDT)
Message-ID: <5f4e66f70705030633w2dc3492dtdd34bb69da58fcbd@mail.gmail.com>
Date: Thu, 3 May 2007 15:33:58 +0200
From: "=?ISO-8859-1?Q?Javier_Rodr=EDguez_S=E1nchez?=" <jyckcrl@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20070501191808.GA19766@aragorn>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_15138_21246852.1178199238000"
References: <20070501191808.GA19766@aragorn>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: GPT on PC/BIOS computers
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
X-List-Received-Date: Thu, 03 May 2007 13:40:45 -0000

------=_Part_15138_21246852.1178199238000
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hello Robert,

I have applied the patch to the latest CVS rev. but when I compile grub2 I
get this error:

grub_setup-util_i386_pc_grub_setup.o: In function `main':
/usr/src/grub2/util/i386/pc/grub-setup.c:666: undefined reference to
`grub_gpt_partition_map_init'
/usr/src/grub2/util/i386/pc/grub-setup.c:768: undefined reference to
`grub_gpt_partition_map_fini'
collect2: ld returned 1 exit status
make: *** [grub-setup] Error 1

I think that both functions are not declared, it is?

If you want I can test with the new versions you made.

Thanks



2007/5/1, Robert Millan <rmh@aybabtu.com>:
>
>
> Here's a patch to enable GPT support for PC/BIOS systems.  Need for GPT is
> increasingly common due availability of > 2 TiB hard drives.
>
> Please let me know if everything is correct.
>
> Some testing would be welcome, too (but be careful, earlier versions of my
> patch had a "feature" that fucked up your partition table - hopefuly fixed
> now, at least Works For Me [tm]).
>
> --
> Robert Millan
>
> My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
> for spam harvesters.  Writing to it will get you added to my black list.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>

------=_Part_15138_21246852.1178199238000
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hello Robert,<br><br>I have applied the patch to the latest CVS rev. but when I compile grub2 I get this error:<br><br>grub_setup-util_i386_pc_grub_setup.o: In function `main&#39;:<br>/usr/src/grub2/util/i386/pc/grub-setup.c
:666: undefined reference to `grub_gpt_partition_map_init&#39;<br>/usr/src/grub2/util/i386/pc/grub-setup.c:768: undefined reference to `grub_gpt_partition_map_fini&#39;<br>collect2: ld returned 1 exit status<br>make: *** [grub-setup] Error 1
<br><br>I think that both functions are not declared, it is?<br><br>If you want I can test with the new versions you made.<br><br>Thanks<br><br><br><br><div><span class="gmail_quote">2007/5/1, Robert Millan &lt;<a href="mailto:rmh@aybabtu.com">
rmh@aybabtu.com</a>&gt;:</span><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><br>Here&#39;s a patch to enable GPT support for PC/BIOS systems.&nbsp;&nbsp;Need for GPT is
<br>increasingly common due availability of &gt; 2 TiB hard drives.<br><br>Please let me know if everything is correct.<br><br>Some testing would be welcome, too (but be careful, earlier versions of my<br>patch had a &quot;feature&quot; that fucked up your partition table - hopefuly fixed
<br>now, at least Works For Me [tm]).<br><br>--<br>Robert Millan<br><br>My spam trap is <a href="mailto:honeypot@aybabtu.com">honeypot@aybabtu.com</a>.&nbsp;&nbsp;Note: this address is only intended<br>for spam harvesters.&nbsp;&nbsp;Writing to it will get you added to my black list.
<br><br>_______________________________________________<br>Grub-devel mailing list<br><a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br><a href="http://lists.gnu.org/mailman/listinfo/grub-devel">http://lists.gnu.org/mailman/listinfo/grub-devel
</a><br><br><br></blockquote></div><br>

------=_Part_15138_21246852.1178199238000--


