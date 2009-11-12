Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N8Ro0-0004ce-VU
	for mharc-grub-devel@gnu.org; Thu, 12 Nov 2009 00:01:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N8Rnz-0004an-Ii
	for grub-devel@gnu.org; Thu, 12 Nov 2009 00:01:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N8Rnv-0004Xh-1R
	for grub-devel@gnu.org; Thu, 12 Nov 2009 00:01:11 -0500
Received: from [199.232.76.173] (port=49380 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N8Rnu-0004Xa-Tu
	for grub-devel@gnu.org; Thu, 12 Nov 2009 00:01:06 -0500
Received: from mail-pz0-f181.google.com ([209.85.222.181]:44377)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N8Rnu-0000fo-ET
	for grub-devel@gnu.org; Thu, 12 Nov 2009 00:01:06 -0500
Received: by pzk11 with SMTP id 11so1191341pzk.14
	for <grub-devel@gnu.org>; Wed, 11 Nov 2009 21:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=sIPX0yRoyF+DG98oP52J9Ds1F0/x71wbbuqfJA0pyds=;
	b=vW7YL6AMd55LpyC47LkqnXqZbdf6+wb27x5/T3mjStR+FGBsFTYSxXk1zhbPDTSTXI
	K59c9lPSwbh30Flyuknsy5FtK+P0NhRWnlyhFFrSgnwLSemGwzFOJGiGIqbzpWXIniMV
	GsPKzx5sNrGDAhRc0jVirkOvpQZtFMtJUc0tk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=P92q+Xi8P+fk4G5m6sZssvn55gJR8a6pvTVbrUkijy+Z/AGwQMlBo1AsxhOfEJWM/S
	Ybf7/dtbelTIgYEcR+GxBTqDYq27PjSbQywvKEIKZ+gxAaHWP6i+mRiy9g+JqCEc/xIX
	ZZeW7Um9R4zx9DMfSwH8nbZnYAy9+Dd/5PD8Y=
MIME-Version: 1.0
Received: by 10.140.172.6 with SMTP id u6mr139632rve.207.1258002065604; Wed, 
	11 Nov 2009 21:01:05 -0800 (PST)
In-Reply-To: <alpine.GSO.2.00.0911111703370.22969@oretfbsg.Jrfg.Fha.PBZ>
References: <8bb81f540911050959u4a240e62wc005f99ea2ee28de@mail.gmail.com>
	<4AF3D2D7.10204@parallels.com>
	<8bb81f540911101628o3d0613eer1d9cf4423a99112a@mail.gmail.com>
	<alpine.GSO.2.00.0911102031250.22969@oretfbsg.Jrfg.Fha.PBZ>
	<ca0f59980911102102t3cca9cdx6f58db6115aa8917@mail.gmail.com>
	<alpine.GSO.2.00.0911111703370.22969@oretfbsg.Jrfg.Fha.PBZ>
Date: Thu, 12 Nov 2009 13:01:05 +0800
Message-ID: <ca0f59980911112101n547174acjb63304c645133fe2@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Feature request: network devices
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
X-List-Received-Date: Thu, 12 Nov 2009 05:01:11 -0000

On Thu, Nov 12, 2009 at 9:08 AM, Seth Goldberg <Seth.Goldberg@sun.com> wrot=
e:
>
>
> Quoting Bean, who wrote the following on Wed, 11 Nov 2009:
>
>> On Wed, Nov 11, 2009 at 12:32 PM, Seth Goldberg <Seth.Goldberg@sun.com>
>> wrote:
>>>
>>> Hi,
>>>
>>> =A0Enhancing the TFTP & PXE boot capabilities of GRUB2 is extremely
>>> important
>>> to our use of GRUB2, so if you're interested in doing this work, please
>>> let
>>> me know so we can coordinate our efforts.
>>
>> Hi,
>>
>> Isn't TFTP and PXE boot support in GRUB2 ready ?
>
> =A0Very basic support is. =A0We (Sun) added a number of other things to L=
egacy
> GRUB (i.e. the ability to select a configuration file based on informatio=
n
> in the DHCP ACK without requiring the downloading of a base grub
> configuration file -- for the simplicity and consistency of our user base=
,
> that's what I need from GRUB2. =A0Requiring the users to have a grub.cfg =
with
> a bunch of if statements is a non-starter, so I'm "backporting" the grub
> configuration file specialization logic to GRUB2.). =A0We also pass the e=
ntire
> DHCP ACK via a non-compliant method in the multiboot structure -- Vladimi=
r
> suggested he'd be cool with extended the multiboot spec to allow that
> explicitly. =A0It prevents the kernel from having to restart DHCP (and fo=
r it
> to know from which interface it was booted). =A0I need to check again, bu=
t i
> don't know if GRUB's TFTP functionality supports different TFTP block siz=
es
> (which is important for us, because the boot archive we load can be quite
> large and can overflow the TFTP packet counter -- I'm not sure if GRUB2
> deals with wraparound of that counter either). =A0So, to sum up, there ar=
e a
> number of things we need that don't exist right now.

Hi,

It's already implemented in my BURG branch, check this thread:

http://lists.gnu.org/archive/html/grub-devel/2009-10/msg00215.html

>=A0And, as was mentioned,
> there's EFI support, which is also essential. =A0PXE under EFI exists app=
ears
> to be as widespread as PXE on BIOS (modulo Apple hardware, as usual).

If you can find related document on how to use the firmware interface,
I can integrate it into grub.

--=20
Bean

My repository: https://launchpad.net/burg
Document: https://help.ubuntu.com/community/Burg


