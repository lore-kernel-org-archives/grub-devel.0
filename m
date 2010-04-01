Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NxN05-0002SO-Ib
	for mharc-grub-devel@gnu.org; Thu, 01 Apr 2010 12:12:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NxN03-0002Q1-Il
	for grub-devel@gnu.org; Thu, 01 Apr 2010 12:12:07 -0400
Received: from [140.186.70.92] (port=50479 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NxN02-0002OC-8r
	for grub-devel@gnu.org; Thu, 01 Apr 2010 12:12:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1NxN00-0000e5-KD
	for grub-devel@gnu.org; Thu, 01 Apr 2010 12:12:06 -0400
Received: from mail-fx0-f227.google.com ([209.85.220.227]:42351)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1NxN00-0000dY-E7
	for grub-devel@gnu.org; Thu, 01 Apr 2010 12:12:04 -0400
Received: by fxm27 with SMTP id 27so567228fxm.8
	for <grub-devel@gnu.org>; Thu, 01 Apr 2010 09:12:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:received:message-id
	:subject:to:content-type:content-transfer-encoding;
	bh=crfHSIO7+fImFUbtNog8bGii3jSb/iLB/Rk0si6B49k=;
	b=Q7QP4DcEe5CtyrcV624vB3hVYz6JrFgrGANCbwELaXtT0EFia1hUaMn7vHvewCWKJA
	skyYitsYc4pND6A8w7+Pb+MrcNfSDT0X1pBse5UzIYcawV8QJ4LmBoyxG3Zf5RAQaaLu
	7oa7pv3f+rQFZV58Z2aFYejld3emfpQ7Fr9BI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=KD+OJtle+54A9ox1kZ65VxAxsvDnUYjREW12cc0NbQvn7N5o9oacSYYJvRwxMCsWUT
	/8eSxhcAMscq5o94nfQNG64Dss76qzw9SvkYmmBHcwOXLrwVmXEMC/AWgxLrFpvKGxRS
	Zme3SUQsr60CTZ/LMexR0WhARjNJiAostwnw4=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.182.198 with HTTP; Thu, 1 Apr 2010 09:11:42 -0700 (PDT)
In-Reply-To: <201003301546.30857.trustlix@linux.vnet.ibm.com>
References: <4BB0FB37.2060906@gmail.com>
	<a5d587fb1003300731g3f8ad93asb3516c8cf5517af2@mail.gmail.com> 
	<4BB23431.3000007@gmail.com>
	<201003301546.30857.trustlix@linux.vnet.ibm.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Thu, 1 Apr 2010 18:11:42 +0200
X-Google-Sender-Auth: fea6f048248cbac5
Received: by 10.239.177.66 with SMTP id u2mr68541hbf.34.1270138322159; Thu, 01 
	Apr 2010 09:12:02 -0700 (PDT)
Message-ID: <k2ia5d587fb1004010911k63c36366rc4cd25a344ab60f5@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB and Google Summer of Code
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
X-List-Received-Date: Thu, 01 Apr 2010 16:12:07 -0000

On 30 March 2010 20:46, Alex Zanetti de Lima
<trustlix@linux.vnet.ibm.com> wrote:
> On Tue 30 Mar 2010 (14:26) Vladimir '=CF=86-coder/phcoder' Serbinenko sai=
d
>> Michal Suchanek wrote:
>> > 2010/3/29 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.co=
m>:
>> >> -Some other hardware which may contain something bootable. We will
>> >> probably have a network subsystem contributed by IBM before Summer so
>> >
>> > Is there some more information about this network =C2=A0subsystem avai=
lable?
>>
>> No, I don't know more details myself except that I provided few
>> skeletons for it. When IBM is ready we'll =C2=A0hear from them. Until
>> thentrying to push would only have negative results
>
> Hi, I'm one of the guys working with grub2 at IBM. That's my first mail t=
o the
> list :)
>
> The default bootloader for PPC machines is still Yaboot (at least on RHEL=
 and
> SLES), and our main goal here at IBM is to contribute code to grub2 to ma=
ke it
> Yaboot's replacement for PPC systems (specifically IBM POWER5, POWER6 and=
 POWER7
> machines).
>
> The most important feature that we were lacking in grub2, from a PPC
> perspective, was netboot. We ported bootp/tftp support from yaboot to gru=
b2, but
> the implementation was PPC specific, relying upon OFW's obp-tftp package =
to
> handle all network communication.
>
> We discussed that with Vladimir, who pointed out the following drawbacks:
> 1) Current implementation was BOOTP/TFTP only. No support for other proto=
cols.
> 2) Almost no shared code between architectures.
> 3) 100% dependent on OFW.
>
> We are now working on a network infrastructure that could be shared by al=
l
> platforms, including protocols, device drivers, etc. Gpxe project is a go=
od
> start point, and most of things are being developed based on it.
>
> Chances are that we'll have something working on x86 soon, and then we'll=
 start
> adding support for PPC (access to PCI bus via OFW, VIO, device drivers fo=
r some
> very specific cards like ehea, etc).
>

I would be interested in the x86 port and something like telnet and/or
VNC terminal for Grub or at least reading configuration from the
network. I guess it would be possible to test and add additional
layers quite easily once one of the network cards emulated in qemu is
supported.

There is already some crypto imported for password support so adding
enough to have SSL would hopefully not be too difficult.

Thanks

Michal


