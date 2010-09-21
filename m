Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OxrIF-0005Nd-Bt
	for mharc-grub-devel@gnu.org; Mon, 20 Sep 2010 21:05:11 -0400
Received: from [140.186.70.92] (port=48033 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OxrIC-0005Cb-Gd
	for grub-devel@gnu.org; Mon, 20 Sep 2010 21:05:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <nparhar@gmail.com>) id 1OxrHu-0004oG-9j
	for grub-devel@gnu.org; Mon, 20 Sep 2010 21:04:51 -0400
Received: from mail-qy0-f176.google.com ([209.85.216.176]:60530)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <nparhar@gmail.com>) id 1OxrHu-0004oC-6H
	for grub-devel@gnu.org; Mon, 20 Sep 2010 21:04:50 -0400
Received: by qyk2 with SMTP id 2so5503020qyk.0
	for <grub-devel@gnu.org>; Mon, 20 Sep 2010 18:04:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=A3edlEYsE+8iDJ8TG/DQa8T0NzE6VX3eLNNpc/tVPoo=;
	b=sdouyKJxufobMFaUcfWKQG/Zo05sD0HL1PWU2HKQgLlmQiE0HXn/AWr15uohTgOpiw
	LoNLVu0PsW8Brstgjs7NfqVoXloqVFwCNL360itX6zrVNq7JvpiDS8/XAQ4J9rVGK0up
	f6U75nf7igWi1dQBzZN8XMh1mie08Gn4hgF4s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=B9STXSoY5+Zjgcd2sminHfRo4WTAMPk1Oxl/5cfGum10i8H3bOBHE54VcUqD6bDRhq
	GaSXc03yehi2LW1lM5EeeXJvqY+RYHjw9oUjgJJUOQMRu9vMP8ZttjvuepTLFTtrSI4F
	7Z6hNeaT3JAaxigGNM+J2gt7LIfzLHa1nPvKc=
MIME-Version: 1.0
Received: by 10.229.218.69 with SMTP id hp5mr6905084qcb.18.1285031089710; Mon,
	20 Sep 2010 18:04:49 -0700 (PDT)
Received: by 10.229.95.79 with HTTP; Mon, 20 Sep 2010 18:04:49 -0700 (PDT)
In-Reply-To: <AANLkTimBuq2iroRN8MVwUu1pxj9WXoxTj7dw=SvMi+uw@mail.gmail.com>
References: <4C97FED4.2000208@gmail.com>
	<AANLkTimBuq2iroRN8MVwUu1pxj9WXoxTj7dw=SvMi+uw@mail.gmail.com>
Date: Mon, 20 Sep 2010 18:04:49 -0700
Message-ID: <AANLkTi=vc4AzG4dtnoBfYnRvkDZ4sT+re+UfxtRujLNL@mail.gmail.com>
From: Navdeep Parhar <nparhar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: 1.99 Release freeze
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 21 Sep 2010 01:05:10 -0000

On Mon, Sep 20, 2010 at 5:57 PM, Navdeep Parhar <nparhar@gmail.com> wrote:
> 2010/9/20 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
>> Hello. A I announced before the release freeze happens at the end of
>> 20th September. Now it's 21st September 0:26 UTC and so I officially
>> announce main trunk as frozen.
>
> GRUB_CONTRIB does not appear to work any more. =C2=A0What is the
> recommended way of building stuff in grub-extras for 1.99?

Never mind.  I missed the part about "Reenabling extras" later in your
email.  So for now there is no decent way to build grub-extras?

Navdeep


>> Only bugfixes and documentation updates
>> are to be done from now on to the trunk. Also patches that were approved
>> before freeze are still allowed in. According to my notes they are:
>> - "[PATCH] Handle partition devices without corresponding disk devices"
>> 09/10/2010 06:33 PM +0100
>> - "[PATCH] USB serial - missing configuration" 09/15/2010 07:58 AM +0200
>>
>> Also some of the improvements have a big importance/effort ratio so as
>> of exception they are allowed to go in:
>> - Detecting LVM/RAID without device.map.
>> - Compressing core on yeeloong
>> - Implementing new part of multiboot2 specification.
>> - Networking by Manoelo Rebelo Abranches.
>> - Writing embedding zone using Reed-Solomon.
>> - Using cache on yeeloong for videocard.
>> - Changing video IDs in linux loader.
>> - Reenabling extras
>>
>> I know this list is longer than it should be but unfortunately I
>> couldn't finish/review them in time.
>>
>> Further exceptions can be granted on case-by-case basis. And of course
>> the developpement in experimental can continue but I recommend everyone
>> to do testing and bug-hunting.
>>
>> I changed version to 1.99~beta0 but I don't do any upload because of
>> these missing parts and known bugs.
>>
>> --
>> Regards
>> Vladimir '=CF=86-coder/phcoder' Serbinenko
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>

