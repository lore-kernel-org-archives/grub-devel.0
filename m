Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M4iNP-0003AY-Ha
	for mharc-grub-devel@gnu.org; Thu, 14 May 2009 17:22:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M4iNN-00039l-SD
	for grub-devel@gnu.org; Thu, 14 May 2009 17:22:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M4iNI-00038T-FX
	for grub-devel@gnu.org; Thu, 14 May 2009 17:22:00 -0400
Received: from [199.232.76.173] (port=51750 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M4iNI-00038Q-95
	for grub-devel@gnu.org; Thu, 14 May 2009 17:21:56 -0400
Received: from mail-ew0-f210.google.com ([209.85.219.210]:62752)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M4iNH-0002d3-RN
	for grub-devel@gnu.org; Thu, 14 May 2009 17:21:56 -0400
Received: by ewy6 with SMTP id 6so2060447ewy.42
	for <grub-devel@gnu.org>; Thu, 14 May 2009 14:21:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=p50V6WSDHlmEsLECEjMd/yz4jBEop/qiOEysM/Bck8k=;
	b=MwCjkb/+1W2pqBksUeKOlZ1UwkTGAgWhJTtwfu4/7btYMPR2ZvsgoCAsPXOk5qyPmo
	4UTAzxwbsOpwHFANLrQtcrOG1pd4dB5GLcFUCPlPPBjpTFKYuIopWI2xpbEBxHORxwgO
	QXNFCDMHmxMm24MzgAFhVhaHRI3SYAfNbFVJg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=rBBEgn6LIrsX5u6b8yec8BAAeFz1Jk2fnnOGHjPF06A2UQJw3chh8McA/Pf/8sy1wO
	Q88855y9GoB1wa86g2XyRd/siKtS4KZA3Whq2gcVSuADUPfSf7BLggy3yUjbov2DAThM
	J2JuXu99d4rzD6zvCCQN2AWmfuuMF5ncZgNJA=
MIME-Version: 1.0
Received: by 10.210.114.1 with SMTP id m1mr3244119ebc.77.1242336115197; Thu, 
	14 May 2009 14:21:55 -0700 (PDT)
In-Reply-To: <7abf96460905141418p694b3dc9qb90ef3f2a500c0d6@mail.gmail.com>
References: <3497C1B2-D191-48B1-9364-1882648F0C7E@mac.com>
	<7abf96460905141418p694b3dc9qb90ef3f2a500c0d6@mail.gmail.com>
Date: Thu, 14 May 2009 23:21:55 +0200
Message-ID: <d7ead6de0905141421q75b160abp8a563cc08b56b27e@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Xserve specs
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
X-List-Received-Date: Thu, 14 May 2009 21:22:02 -0000

On Thu, May 14, 2009 at 11:18 PM, Chip Panarchy <forumanarchy@gmail.com> wr=
ote:
> That's it?
>
> I though that the Xserve's were meant to be really powerful...
>
This message has nothing to do in this list. It's not constructive and
just expression of opinion totally irrelevant to the topic.
> On Fri, May 15, 2009 at 7:17 AM, Drew Rosen <drewsta@mac.com> wrote:
>>
>> Hi Guys.
>> Here's our machines... Let us know if you have any more recommendations.=
..
>> THANK U.
>>
>>
>> Hardware Overview:
>> =A0 Model Name: Xserve
>> =A0 Model Identifier: Xserve1,1
>> =A0 Processor Name: Dual-Core Intel Xeon
>> =A0 Processor Speed: 2.66 GHz
>> =A0 Number Of Processors: 2
>> =A0 Total Number Of Cores: 4
>> =A0 L2 Cache (per processor): 4 MB
>> =A0 Memory: 4 GB
>> =A0 Bus Speed: 1.33 GHz
>> =A0 Boot ROM Version: XS11.0080.B00
>> =A0 SMC Version: 1.11f5
>> =A0 LOM Revision: 1.2.1
>> =A0 Serial Number: G8652097V2Q
>>
>> Begin forwarded message:
>>
>> From: decoder <decoder@own-hero.net>
>> Date: May 14, 2009 2:15:19 PM PDT
>> To: The development of GRUB 2 <grub-devel@gnu.org>
>> Subject: Re: latest grub for xserve tests
>> Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
>> decoder wrote:
>>
>> I've got an Xserve 2,1 to run with grub + a patch that phcoder wrote for=
 me.
>> I think it is in the SVN now though :)
>>
>> I have to correct this: as phcoder just told me on IRC, the patch isn't =
in
>> SVN yet, but I can provide you the patch:
>> http://users.own-hero.net/~decoder/xserve21.patch
>>
>> Apply it against SVN revision 2194 then it should be working. Use a grub
>> config as described in the ubuntu thread, if it doesn't work, I can give=
 you
>> mine as soon as I have access to it again :)
>>
>>
>> Regards,
>>
>>
>> Chris
>>
>>
>>
>>
>>
>>
>> Drew Rosen wrote:
>>
>> Hi Everybody.
>>
>> Can someone give a newbie grub person some instructions / links for the
>> latest/best grub to use in an attempt to get a linux OS running well on =
the
>> Apple Xserve Server MacIntel.
>>
>> Thanks!
>>
>>
>> _______________________________________________
>>
>> Grub-devel mailing list
>>
>> Grub-devel@gnu.org
>>
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>> ------------------------------------------------------------------------
>>
>> _______________________________________________
>>
>> Grub-devel mailing list
>>
>> Grub-devel@gnu.org
>>
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko


