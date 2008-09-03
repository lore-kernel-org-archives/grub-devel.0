Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KaoON-0007HP-D8
	for mharc-grub-devel@gnu.org; Wed, 03 Sep 2008 05:11:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KaoOJ-0007FG-Rm
	for grub-devel@gnu.org; Wed, 03 Sep 2008 05:11:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KaoOI-0007E5-Os
	for grub-devel@gnu.org; Wed, 03 Sep 2008 05:11:06 -0400
Received: from [199.232.76.173] (port=49863 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KaoOI-0007Dw-Hg
	for grub-devel@gnu.org; Wed, 03 Sep 2008 05:11:06 -0400
Received: from fg-out-1718.google.com ([72.14.220.153]:2156)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1KaoOH-000081-HK
	for grub-devel@gnu.org; Wed, 03 Sep 2008 05:11:05 -0400
Received: by fg-out-1718.google.com with SMTP id l26so106290fgb.30
	for <grub-devel@gnu.org>; Wed, 03 Sep 2008 02:11:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type:content-transfer-encoding;
	bh=VHTrI75zetUoSlAAUJyc5Hjr7vHk3Fxg+kRW9cWAnno=;
	b=uUM+H1VQLuoUAH/ZHnRDefS73woOeXmJdiZj/KTviCBPv/Xp4jLYbu69QVyvFBxspF
	c/CILRLg1HuvaP3+M4N1bYLLST4Yp3w4hOgr/sKJMzaUfe3rRofhT5DpmnB94cwAJXn4
	OZMxa5gLF0jM6BFm0XpbUIxXSGJFRVgRFrbjc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type
	:content-transfer-encoding;
	b=FzLkYQNAyBWSgnRJxAWt/VW7wlq60LH4iOlmF/yD0ExTo8T3+XporQWssvSVfQhF+V
	3Iz5jZXXvPJZVFjaHhnz7GRN9W4payRF5256nlpwRJQobHJ/6vzIgitGbKL5hYPBSO20
	mAXH1ZmBjWiZWOCxHM/u0Pr5+6QWBxp8XhhG4=
Received: by 10.86.77.5 with SMTP id z5mr6475138fga.10.1220433062010;
	Wed, 03 Sep 2008 02:11:02 -0700 (PDT)
Received: from ?192.168.1.15? ( [83.76.170.177])
	by mx.google.com with ESMTPS id l12sm9474851fgb.6.2008.09.03.02.10.59
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 03 Sep 2008 02:11:00 -0700 (PDT)
Message-ID: <48BE54A2.1070008@gmail.com>
Date: Wed, 03 Sep 2008 11:10:58 +0200
From: phcoder <phcoder@gmail.com>
User-Agent: Thunderbird 2.0.0.16 (X11/20080724)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <48BD4C52.6040308@gmail.com>	<1220367299.23879.15.camel@localhost>
	<48BD62BE.7090507@gmail.com>	<1220373059.23879.25.camel@localhost>
	<48BD8847.9030502@gmail.com>	<1220386216.23879.55.camel@localhost>
	<48BDBC96.3010602@gmail.com>	<1220398682.23879.70.camel@localhost>
	<48BDD573.5010809@gmail.com> <1220403254.23879.81.camel@localhost>
In-Reply-To: <1220403254.23879.81.camel@localhost>
X-Enigmail-Version: 0.95.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Sendkey patch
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
X-List-Received-Date: Wed, 03 Sep 2008 09:11:08 -0000

Javier Martín wrote:
> El mié, 03-09-2008 a las 02:08 +0200, phcoder escribió:
>> Hello, again.
>> Javier Martín wrote:
>>> We have 63 sectors = 32256 bytes (sectors range from 0 to 63 and the
>>> first is used by the MBR).
>>>
>> I've just rechecked on my system. My first partition begins at sector
>> number 63. This is the value I've seen at most systems. So last usable
>> sector is 62. Sector 0 is MBR. So we have 62 sectors
> Oops, true! How strange. So there was no sector 63 in the CHS model and
> that is why the first sector of cyl 1 (the start of the first partition)
> is LBA 63... Does anyone know the historical reasons for this?
> 
int 0x13:0x08 can't return more than 63 sectors per track.
http://en.wikipedia.org/wiki/Int_13h#INT_13h_AH.3D08h:_Read_Drive_Parameters
>> I'll have a look at it but not sure to find anything since I'm not
>> familiar with either ata or reiserfs internal structure.
> I was not suggesting that it was you or me who did it; it was a general
> "call" for GRUB devs... (ahem xD)
> 
I understand. I was saying that I'll just have a look at least to know
what I'm talking about. But even if we manage to decrease the size of
reiserfs module there are still other FS which could result in big
modules e.g. ZFS.
>>> Thus, while you are right in prioritizing kernel size; why not optimize
>>> reiserfs a bit instead of killing our (and future maintainers') eyes and
>>> brains to shave less than 40 bytes from kernel? I suppose the story
>>> would be similar with ata, because it is a new module that is yet in
>>> development.
>> Well the point is that if we don't do it now and then one day we'll have
>> to squeeze the core it will be very difficult to find places like this.
> Yes, but my point is that 40 bytes is so small a difference

40 bytes are small but 40 bytes per small interface is a big difference

> that it can
> offset by simply rewriting error strings in kernel and other smallish
> non-intrusive changes and thus we should prioritize future
> maintainability. However, eventually this is not our decision to make:
> the Overlords here (mainly Marco, but also Robert, Vesa and Bean) are
> the ones who should, likely only once the interface is established,
> decide how to conjugate the Prime Directive of "keep kernel small" with
> code complexity in this particular case.
> 
You have the point. But if we don't discuss this matter the choice made
by maintainers can be random.
> -Habbit

Vladimir 'phcoder' Serbinenko


