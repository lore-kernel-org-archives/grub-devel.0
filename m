Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KBScw-00020P-HQ
	for mharc-grub-devel@gnu.org; Wed, 25 Jun 2008 06:53:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KBSct-0001zH-Hk
	for grub-devel@gnu.org; Wed, 25 Jun 2008 06:53:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KBScr-0001xL-IU
	for grub-devel@gnu.org; Wed, 25 Jun 2008 06:53:22 -0400
Received: from [199.232.76.173] (port=59398 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KBScr-0001x7-Dc
	for grub-devel@gnu.org; Wed, 25 Jun 2008 06:53:21 -0400
Received: from ag-out-0708.google.com ([72.14.246.251]:13407)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KBScp-0002th-2p
	for grub-devel@gnu.org; Wed, 25 Jun 2008 06:53:19 -0400
Received: by ag-out-0708.google.com with SMTP id 31so14608020agc.10
	for <grub-devel@gnu.org>; Wed, 25 Jun 2008 03:53:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=yP+6ErN8pDpurnNtv8MoMsJfwVIVrFoHexa40xq73UA=;
	b=gUfs/scpb8YqnOfXSAaTNDmK53zhisugyG112Hi61SL81DeIHoUF8he0/MQNyr6bcP
	oUT2dP3PyiI4CIM2dBGtAS5zeYq+BCRxwrc2SYfz4lM0rv8GdNSO1hnmUne8eC/noQc8
	0yQAlJ9w/LSMmot++groUKtO5UBOszw97roMA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=EAb0WRK7tY+jXMuP6QmzIDtflUpg7whSyhkqCccHvQH11CosGevnAhx5Wg89zKnJGE
	WvNiwP+LpMeo9YrgJtc34DhOxI+hBIZDg5eUtVebhbfZulvUfbVm7UdM5dsiQd20Lqu/
	V/OPK0SFajivybf9v1SzOf/Yfo7sAjlyBG/RM=
Received: by 10.110.105.10 with SMTP id d10mr8196762tic.52.1214391197981;
	Wed, 25 Jun 2008 03:53:17 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Wed, 25 Jun 2008 03:53:17 -0700 (PDT)
Message-ID: <ca0f59980806250353r44679060j42899d4179560b66@mail.gmail.com>
Date: Wed, 25 Jun 2008 18:53:17 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87lk0t7r66.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <ca0f59980806241311q5f5448a4i701772b76fab1299@mail.gmail.com>
	<1214339916.16792.1.camel@localhost>
	<ca0f59980806242205u7c58c8b7oab2ebe1bebf5238c@mail.gmail.com>
	<87lk0t7r66.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Loading windows in macbook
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
X-List-Received-Date: Wed, 25 Jun 2008 10:53:24 -0000

On Wed, Jun 25, 2008 at 6:19 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> Bean <bean123ch@gmail.com> writes:
>
>> On Wed, Jun 25, 2008 at 4:38 AM, Javier Mart=EDn <lordhabbit@gmail.com> =
wrote:
>>> El mi=E9, 25-06-2008 a las 04:11 +0800, Bean escribi=F3:
>>>> 2. Macbook will halt if we disable a20, so I add a new option
>>>> --keep-a20 to keep the a20 gate open.
>>> Does any OS fail to boot if it has A20 enabled when it is jumped to?
>>> AFAIK some BIOS even had an option to enable it at POST time, so I thin=
k
>>> we should make this new option the default and have an option called
>>> "--reset-a20" or something like that.
>>
>> I don't know of any os that would fail if a20 is enabled. Normally,
>> they try to enable it as soon as possible as they need to access upper
>> memory. So making it default is not a bad idea.
>
> It's disabled for legacy reasons.  Some old DOS applications expect
> addresses to wrap around.  And thus a20 gate should be disabled.

Right, but new version of dos will enable a20 as well, so application
that depend on such feature would have serious compatibility issue.
Anyway, the question is whether we should leave it on by default. A20
is a common issue for buggy bios, I think we should leave it alone as
much as possible.

--=20
Bean


