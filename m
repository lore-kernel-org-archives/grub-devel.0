Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N87OI-00057h-EB
	for mharc-grub-devel@gnu.org; Wed, 11 Nov 2009 02:13:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N87OG-000566-2P
	for grub-devel@gnu.org; Wed, 11 Nov 2009 02:13:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N87O9-00051V-Vu
	for grub-devel@gnu.org; Wed, 11 Nov 2009 02:13:14 -0500
Received: from [199.232.76.173] (port=47091 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N87O9-00051C-If
	for grub-devel@gnu.org; Wed, 11 Nov 2009 02:13:09 -0500
Received: from mail-px0-f196.google.com ([209.85.216.196]:36635)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N87O9-0007gw-7I
	for grub-devel@gnu.org; Wed, 11 Nov 2009 02:13:09 -0500
Received: by pxi34 with SMTP id 34so600392pxi.8
	for <grub-devel@gnu.org>; Tue, 10 Nov 2009 23:13:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=YJWDBQqxYd4wGF8UuHwvWvr1cz5pkoc/nKdpPKFfl9s=;
	b=Fb1dVWwcmxb8hplObBuE9TDsS/aK6r7hUFL8ZJTQMtqrN0a4UrCBofDLCxs6zwAHuh
	Z2erUn80wr8/dFhta1KqQYey4qs2/iY1punGsV3UDTq/aVXK6rZu3ggX1BnLLvMmQYc5
	ZqYqMTS4ZxibefGx5SPtJoByIPkexFssCvqXQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=j1J7fJOFqWN/iQTrgW/E38WdLllR1lkcnuL0hSz99+eX1LH+dkMVIYIbtBSZiXoWE5
	mtbSllwNXsAuaktM4fnpJq13fHZGdADsd/Sw3Zfwp6qJSj1l04boiney6fY0h4HMcFqW
	/9f7v0pU0uwEc1+GTv/Puf/RCicbRHABZuQTU=
MIME-Version: 1.0
Received: by 10.140.125.15 with SMTP id x15mr295254rvc.0.1257923588013; Tue, 
	10 Nov 2009 23:13:08 -0800 (PST)
In-Reply-To: <4AFA618F.7070000@parallels.com>
References: <8bb81f540911050959u4a240e62wc005f99ea2ee28de@mail.gmail.com>
	<4AF3D2D7.10204@parallels.com>
	<8bb81f540911101628o3d0613eer1d9cf4423a99112a@mail.gmail.com>
	<alpine.GSO.2.00.0911102031250.22969@oretfbsg.Jrfg.Fha.PBZ>
	<ca0f59980911102102t3cca9cdx6f58db6115aa8917@mail.gmail.com>
	<4AFA618F.7070000@parallels.com>
Date: Wed, 11 Nov 2009 15:13:07 +0800
Message-ID: <ca0f59980911102313ud071601td4fb2e6193c879ac@mail.gmail.com>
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
X-List-Received-Date: Wed, 11 Nov 2009 07:13:16 -0000

On Wed, Nov 11, 2009 at 3:02 PM, Vasily Averin <vvs@parallels.com> wrote:
> Bean wrote:
>> On Wed, Nov 11, 2009 at 12:32 PM, Seth Goldberg <Seth.Goldberg@sun.com> =
wrote:
>>> Hi,
>>>
>>> =A0Enhancing the TFTP & PXE boot capabilities of GRUB2 is extremely imp=
ortant
>>> to our use of GRUB2, so if you're interested in doing this work, please=
 let
>>> me know so we can coordinate our efforts.
>>
>> Hi,
>>
>> Isn't TFTP and PXE boot support in GRUB2 ready ?
>
> IMHO it works well for i386 arch only. For efi it isn't.

Hi,

Right, but it shouldn't be difficult to implement if firmware support
it. BTW, i see that UEFI have PXE header files, but don't know if it's
available in real hardware.

--=20
Bean

My repository: https://launchpad.net/burg
Document: https://help.ubuntu.com/community/Burg


