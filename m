Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NZWF2-0006B4-3E
	for mharc-grub-devel@gnu.org; Mon, 25 Jan 2010 16:13:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NZWF0-0006AM-V8
	for grub-devel@gnu.org; Mon, 25 Jan 2010 16:12:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NZWEw-00068R-9K
	for grub-devel@gnu.org; Mon, 25 Jan 2010 16:12:58 -0500
Received: from [199.232.76.173] (port=58279 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NZWEw-00068K-6f
	for grub-devel@gnu.org; Mon, 25 Jan 2010 16:12:54 -0500
Received: from mail-fx0-f216.google.com ([209.85.220.216]:34956)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1NZWEv-0003ci-Tw
	for grub-devel@gnu.org; Mon, 25 Jan 2010 16:12:54 -0500
Received: by fxm8 with SMTP id 8so3035025fxm.26
	for <grub-devel@gnu.org>; Mon, 25 Jan 2010 13:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=xhQkW50n/LzCPve2zTrHKeIQn6jiG7KpZWCW5wCzRCU=;
	b=psBZtLrIpW3OS6oT9nP4bLOojhubl8mtTEua2ODkMUZ+vWCWg0/FENZoiy2wcrF3PB
	VkKXFEPHBwFx1X/SCWqaxdOPo6j+9qTFyX2zt9qAXXiBhsKj491P3KoKw8y1HuXS4WWo
	OrJR9TgURDxueo2ZWBdjBsiWIR8Qvktz03xdM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Dz1udmI6iXBAhotSeJSOELL76ha2WCTd7qnqenh5DrjpY+hb+bgaLAasluz7jqa0Mg
	x313pnGeVadzORq/7kd3GHXDl+eGznB9eikOKXCvRp0S25SW0c2+Wbuh1fJmdIN0fXl8
	xgvYqZCN+VyR5CxHK5C/XUJ8o8VpIBpBqVE+8=
MIME-Version: 1.0
Received: by 10.239.185.13 with SMTP id a13mr812019hbh.201.1264453971797; Mon, 
	25 Jan 2010 13:12:51 -0800 (PST)
In-Reply-To: <3c6a49541001250522m3ae8370fp6efaf8cba788a59e@mail.gmail.com>
References: <3c6a49541001250522m3ae8370fp6efaf8cba788a59e@mail.gmail.com>
Date: Mon, 25 Jan 2010 15:12:51 -0600
Message-ID: <2e59e6971001251312t36354e3dpeecbfc9fa88a13ee@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Changes in GRUB help
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 25 Jan 2010 21:12:59 -0000

On Mon, Jan 25, 2010 at 7:22 AM, KESHAV P.R. <skodabenz@gmail.com> wrote:
>> Date: Mon, 25 Jan 2010 09:08:45 +0100
>> From: Robert Millan <rmh@aybabtu.com>
>> Subject: Re: Changes in GRUB help
>> To: The development of GNU GRUB <grub-devel@gnu.org>
>> Message-ID: <20100125080845.GI13584@thorin>
>> Content-Type: text/plain; charset=3Dus-ascii
>>
>> On Sun, Jan 24, 2010 at 11:15:11PM +0530, KESHAV P.R. wrote:
>> > * Add support for Fedora's initramfs (semi-patch attached) - name like
>> > initramfs-2.6.31.9-174.fc12.x86_64.img .
>>
>> Your patch looks like it ought to work; =C2=A0have you tested it?
>>
>> > Please document grub-extras in grub.enbug.org website.
>>
>> You can do that if you like; it's a wiki.
>>
>> --
>> Robert Millan
>
> Yes, the patch definitely works. It is part of Fedora's GRUB2 src-rpm
> package. But I changed the 10_linux.in file manually before compiling gru=
b2.
> The strange thing is that even without any initrd line in the menuentry, =
the
> Fedora system boots successfully (my guess is that the Fedora's kernel
> searches for its compatible initramfs file without relying on grub or
> grub2).

Linux initramfs is inside the kernel binary, not a separate file, and
so needs no extra support from the bootloader.

>
> As for documenting grub-extras, I don't know how to use a wiki . Also ple=
ase
> change the behavior of the "help" command as soon as possible. Thank you.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


