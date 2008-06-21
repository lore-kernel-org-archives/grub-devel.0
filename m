Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KA4RO-0000dQ-Sw
	for mharc-grub-devel@gnu.org; Sat, 21 Jun 2008 10:51:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KA4RN-0000dL-NE
	for grub-devel@gnu.org; Sat, 21 Jun 2008 10:51:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KA4RM-0000d9-AL
	for grub-devel@gnu.org; Sat, 21 Jun 2008 10:51:45 -0400
Received: from [199.232.76.173] (port=53967 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KA4RM-0000d6-3w
	for grub-devel@gnu.org; Sat, 21 Jun 2008 10:51:44 -0400
Received: from wf-out-1314.google.com ([209.85.200.168]:17480)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bram.diederik@gmail.com>) id 1KA4RL-0002PO-I8
	for grub-devel@gnu.org; Sat, 21 Jun 2008 10:51:43 -0400
Received: by wf-out-1314.google.com with SMTP id 28so1393006wfc.24
	for <grub-devel@gnu.org>; Sat, 21 Jun 2008 07:51:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=vl4Y1fbdX1gq4igq/iWv5lJp98t/MAb4AtZ8YAJJ2yI=;
	b=IS2xMvWtXbjlI8ZWrn/AvZHdhCot1h779s4MTIzHvl6hcU+0OdzomMDo8vn7trKClR
	AfLuhjPzekjdLB3fua50gBj+zmtwk1/cmQMj9+iDTQF7EpMkuVnqRvpbInz+6LKJjesR
	TRIp7WfJlmfkngEZOD9b883bEcM9QdDcrDswo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=Tp29yoG6riZorw8wDmBRJw4B8erPa6Vrio80CvkFIipbp6lEvKgJ2wmElQAoua/NQ/
	GtdM98f8PqgrwbepQHRTq29D/N2puXmGXWVSg+C1PXK3Ys4VSRr8VXlwQRbGCuHL75WC
	cwhrwbUazmyy7qz4momAx2d3p17MPV+9JMspM=
Received: by 10.142.148.10 with SMTP id v10mr2317850wfd.51.1214059900997;
	Sat, 21 Jun 2008 07:51:40 -0700 (PDT)
Received: by 10.151.48.15 with HTTP; Sat, 21 Jun 2008 07:51:40 -0700 (PDT)
Message-ID: <f72b9560806210751k44e778c3g167f3b1f30eb035c@mail.gmail.com>
Date: Sat, 21 Jun 2008 16:51:40 +0200
From: "Bram Diederik" <bram.diederik@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1214058907.10018.39.camel@localhost>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <20080619133147.GA5018@thorin>
	<485AA89A.5030404@isaac.cedarswampstudios.org>
	<20080621141907.GC24465@thorin> <1214058907.10018.39.camel@localhost>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] add a counter in grub_dprintf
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
X-List-Received-Date: Sat, 21 Jun 2008 14:51:45 -0000

On Sat, Jun 21, 2008 at 4:35 PM, Javier Mart=EDn <lordhabbit@gmail.com> wro=
te:
> El s=E1b, 21-06-2008 a las 16:19 +0200, Robert Millan escribi=F3:
>> But space in post-mbr area is precious, and if we can save a bit, it mea=
ns
>> less users who will run into trouble in first place.
>>
>
> Disclaimer: the following is just the product of brainstorming from a
> mind tortured by hours of studying projective geometry. Use with care ^^
>
> Why not modify the build system to create _two_ instances of kernel.img,
> one with and another without debugging? grub_mkimage would create the
> normal, smaller core.img (without dprintf) for installing and embedding;
> and store a core_dbg.img in the /boot/grub folder, so that if
> instrumentation is required the only thing the users needs to do is
> chain that debug version of GRUB:
>
>    grub> multiboot /boot/grub/core_dbg.img
>    grub> boot
>
> Another option would be to separate grub_dprintf into a module of its
> own that could, or could not, go into core.img depending on space
> pressure. We'd still need a "grub_dprintf" in the kernel, but it would
> just reduce to "Is debug.mod loaded? Yes->call debug_grub_dprintf". This
> would only result in a substantial reduction of kernel if grub_dprintf
> is currently a big function (and I haven't even taken a look at it) with
> format substitution and all. The downside is that we'd have no dprintf
> at all until modules are loaded, though some logic can be hardcoded so
> that debug.mod is loaded first, if present.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

Or a set-grub-debug command that triggers grub to debug (load debug
module) on next boot. If you're already going to hard code something.
(you can set the next default boot so why not this)

Looks very logical to me.
You're only going (and want) to debug when something went wrong.
(except devels)
its also the most user friendly way. you can set that flag from grub or any=
 OS.
giving you info you need but normally don't want to see.


