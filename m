Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MypVv-0005zq-RI
	for mharc-grub-devel@gnu.org; Fri, 16 Oct 2009 12:18:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MypVu-0005yX-IK
	for grub-devel@gnu.org; Fri, 16 Oct 2009 12:18:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MypVq-0005vl-Pl
	for grub-devel@gnu.org; Fri, 16 Oct 2009 12:18:46 -0400
Received: from [199.232.76.173] (port=37555 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MypVq-0005vc-Gw
	for grub-devel@gnu.org; Fri, 16 Oct 2009 12:18:42 -0400
Received: from mail-gx0-f224.google.com ([209.85.217.224]:38333)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1MypVq-0000E2-8Z
	for grub-devel@gnu.org; Fri, 16 Oct 2009 12:18:42 -0400
Received: by gxk24 with SMTP id 24so4295281gxk.6
	for <grub-devel@gnu.org>; Fri, 16 Oct 2009 09:18:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=mJ6OGZrGMdKGgWE4I06VYyViWSkeW0tTn3+iaSox2vs=;
	b=PMptotj5FupAJBR+yp+rw5vZvQ7q6vlhsY3nM5C7OC3VLNaDJbEX0JLYq4ROBNzF7V
	WYB7QQKaazgkedvydlNi444tWaiOwPnW2cuPMvOY6Ybd35iiOyP6B8RuF9iTD9MyhJVN
	sq5jBJyu6f+0yPVOnpduLY4LHUAlWsPgCCKIg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=N7iKaz7TEbTBQPrtspY6Jg9mgM+orCkwM9kxeN80IjKasnmBDERHYDIUkJ2JzDdJDv
	B891bTGCFZtfUqWsR0l8PnMYglwR5ANjYQ0rQANBM8KZyJOspoLWXCBwZYKX8VTGNpG0
	0/9+DpiuFWkRuhfawMvEHYeR2igpDMtmeuhBg=
MIME-Version: 1.0
Received: by 10.239.144.137 with SMTP id o9mr147572hba.199.1255709919761; Fri, 
	16 Oct 2009 09:18:39 -0700 (PDT)
In-Reply-To: <ad2655cb0910150944o42c37ed6w3b05d7fddab28733@mail.gmail.com>
References: <b2ac5deb0910070652y4ebecc46o7d7cdc1012f9dbcb@mail.gmail.com>
	<1254926336.2818.5.camel@fz.local>
	<b2ac5deb0910120521w5ea01b0eje50500ee46ec878b@mail.gmail.com>
	<b1ebdcad0910121636j5fa9a946o24950fe0148f8d1@mail.gmail.com>
	<20091014164624.GB1739@thorin>
	<ad2655cb0910150944o42c37ed6w3b05d7fddab28733@mail.gmail.com>
Date: Fri, 16 Oct 2009 11:18:39 -0500
Message-ID: <2e59e6970910160918h49484d13r1f47a3b6ef3d208b@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Handling multiple cores by GRUB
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
X-List-Received-Date: Fri, 16 Oct 2009 16:18:46 -0000

On Thu, Oct 15, 2009 at 11:44 AM, James Courtier-Dutton
<james.dutton@gmail.com> wrote:
> 2009/10/14 Robert Millan <rmh@aybabtu.com>:
>> But I don't think this would be desireable except in very specific situa=
tions,
>> and I'm not sure which ones. =C2=A0Perhaps loading a compressed file wou=
ld be an
>> example (so that uncompression and disk poll can be done in parallel).
>>
>
> Not specifically related, but why is grub reading a file from a USB
> stick so slow when compared with say reading the HD.
> I mean slow, it is about 20 times slower here.

What model USB stick?  Consumer-grade NAND flash controllers really
are 10-15x slower than a recent SATA hard disk.  (7MB/s vs 110MB/s on
read).  Only the expensive SSD, which access many NAND flash chips in
parallel, can meet or exceed hard disk speeds.  And USB 2.0 High Speed
maxes out at about 1/3 of hard disk speed, Firewire 800 or USB 3.0
Ultra or eSATA would overcome that.  But most likely you are just
using slow flash memory with a cheap controller.

>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


