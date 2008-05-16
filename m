Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jx42X-0000z1-CO
	for mharc-grub-devel@gnu.org; Fri, 16 May 2008 13:48:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jx42U-0000wU-V5
	for grub-devel@gnu.org; Fri, 16 May 2008 13:48:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jx42T-0000u4-4J
	for grub-devel@gnu.org; Fri, 16 May 2008 13:48:18 -0400
Received: from [199.232.76.173] (port=57460 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jx42S-0000tl-TK
	for grub-devel@gnu.org; Fri, 16 May 2008 13:48:16 -0400
Received: from py-out-1112.google.com ([64.233.166.181]:55773)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <isaacmarcos100010@gmail.com>) id 1Jx42S-0002bF-57
	for grub-devel@gnu.org; Fri, 16 May 2008 13:48:16 -0400
Received: by py-out-1112.google.com with SMTP id u52so746229pyb.1
	for <grub-devel@gnu.org>; Fri, 16 May 2008 10:48:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	bh=R2HgUzONQwDXyZsNAQch7rtim0+MEJ97ZlMpBmm7eKE=;
	b=Y+qDNkLgOTcJXgn0DtZ4dyP6YC/THqDkVcHnOv/Rj2ANzqcT69NWRmmGMG6Kjg8tsihrgsKLb21rRTOeM9j3iT7as8qs/kbVdDDVfjfexpJB0k59aYccBQtPfGG6TJ5mkzgZsbaT/2m5qFgcsLVW09uqI51ytZwYAIYvuWUavn0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=rQ7hU1gZ4TzbpUyQqp/K7FNYbFGpzjubn7vzChCMZ8tIhdFHS7nlqarYlNSi/kfSsjOBQMIUHk6gP+E8G8PHHiWCahXocyndjzPfY0QJy9989vAoauNBtixtxgHO8j4xA4LS6scfMK2+vbOn99NfbN5YPMZs2MVq8lA7yh57OQY=
Received: by 10.114.38.2 with SMTP id l2mr3985969wal.69.1210960094521;
	Fri, 16 May 2008 10:48:14 -0700 (PDT)
Received: by 10.114.176.4 with HTTP; Fri, 16 May 2008 10:48:14 -0700 (PDT)
Message-ID: <3ac92b10805161048q6b4e12b4kd8cca66644d904a9@mail.gmail.com>
Date: Sat, 17 May 2008 13:18:14 +1930
From: "Isaac Marcos" <isaacmarcos100010@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1210891552.2360.35.camel@dv>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_14622_23834046.1210960094513"
References: <200805080454.54578.isaacmarcos100010@gmail.com>
	<200805091213.27785.isaacmarcos100010@gmail.com>
	<1210366588.14815.11.camel@dv>
	<200805120915.01236.isaacmarcos100010@gmail.com>
	<1210891552.2360.35.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub-probe gets a segfault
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
X-List-Received-Date: Fri, 16 May 2008 17:48:19 -0000

------=_Part_14622_23834046.1210960094513
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

2008/5/16 Pavel Roskin <proski@gnu.org>:

> On Mon, 2008-05-12 at 09:14 -0430, Isaac M. Marcos wrote:
>
> > (gdb) print mda_size
> > $1 = 192512
> >
> > not what you though :-(
>
> OK, we have something interesting here.  mda_size is 192512 (0x2f000).
> rlocn->offset is 92672 (0x16a00).  But (q - metadatabuf) is 325120
> (0x4f600).  So, the initial value of q was within the buffer, but the
> value that caused the segfault was outside the buffer.
>
> It means that GRUB could not find any space character in the buffer and
> kept scanning until it hit unallocated space.  I believe it's not valid
> LVM metadata.
>
> > $ sudo pvck /dev/sda6
> >   Device /dev/sda6 not found (or ignored by filtering).
>
> So, it's not a LVM physical volume.
>
> > /dev/sda6            3397        6561    25422831   fd  Linux raid
> autodetect
>
> It's a RAID partition.  I guess RAID partitions have a different layout.
>
> The fix would be to reject RAID partitions in grub_lvm_scan_device().
> The only validity check in that function is presence of the LVM label in
> the first 4 sectors.  Perhaps additional checks are needed.
>
>
Good find Pavel. :-)

Just a question, /dev/sda5 has an equivalent setup:
# pvck /dev/sda5
  Device /dev/sda5 not found (or ignored by filtering).
/dev/sda5             232        3396    25422831   fd  Linux raid
autodetect

Why grub-probe doesn't fail on /dev/sda5?

-- 
Cases are always threesome:
Best case, Worst case, and Just in case

------=_Part_14622_23834046.1210960094513
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<br><br><div class="gmail_quote">2008/5/16 Pavel Roskin &lt;<a href="mailto:proski@gnu.org">proski@gnu.org</a>&gt;:<br><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div class="Ih2E3d">On Mon, 2008-05-12 at 09:14 -0430, Isaac M. Marcos wrote:<br>
<br>
&gt; (gdb) print mda_size<br>
&gt; $1 = 192512<br>
&gt;<br>
&gt; not what you though :-(<br>
<br>
</div>OK, we have something interesting here. &nbsp;mda_size is 192512 (0x2f000).<br>
rlocn-&gt;offset is 92672 (0x16a00). &nbsp;But (q - metadatabuf) is 325120<br>
(0x4f600). &nbsp;So, the initial value of q was within the buffer, but the<br>
value that caused the segfault was outside the buffer.<br>
<br>
It means that GRUB could not find any space character in the buffer and<br>
kept scanning until it hit unallocated space. &nbsp;I believe it&#39;s not valid<br>
LVM metadata.<br>
<div class="Ih2E3d"><br>
&gt; $ sudo pvck /dev/sda6<br>
&gt; &nbsp; Device /dev/sda6 not found (or ignored by filtering).<br>
<br>
</div>So, it&#39;s not a LVM physical volume.<br>
<div class="Ih2E3d"><br>
&gt; /dev/sda6 &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;3397 &nbsp; &nbsp; &nbsp; &nbsp;6561 &nbsp; &nbsp;25422831 &nbsp; fd &nbsp;Linux raid autodetect<br>
<br>
</div>It&#39;s a RAID partition. &nbsp;I guess RAID partitions have a different layout.<br>
<br>
The fix would be to reject RAID partitions in grub_lvm_scan_device().<br>
The only validity check in that function is presence of the LVM label in<br>
the first 4 sectors. &nbsp;Perhaps additional checks are needed.<br>
<div><div></div><div class="Wj3C7c"><br></div></div></blockquote></div><br>Good find Pavel. :-)<br><br>Just a question, /dev/sda5 has an equivalent setup:<br clear="all"># pvck /dev/sda5<br>&nbsp; Device /dev/sda5 not found (or ignored by filtering).<br>
/dev/sda5&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 232&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 3396&nbsp;&nbsp;&nbsp; 25422831&nbsp;&nbsp; fd&nbsp; Linux raid autodetect<br><br>Why grub-probe doesn&#39;t fail on /dev/sda5?<br><br>-- <br>Cases are always threesome:<br>Best case, Worst case, and Just in case

------=_Part_14622_23834046.1210960094513--


