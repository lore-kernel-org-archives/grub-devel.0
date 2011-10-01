Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R9oit-0006ko-HY
	for mharc-grub-devel@gnu.org; Fri, 30 Sep 2011 21:50:39 -0400
Received: from eggs.gnu.org ([140.186.70.92]:45037)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bvk.groups@gmail.com>) id 1R9oiq-0006ki-Rz
	for grub-devel@gnu.org; Fri, 30 Sep 2011 21:50:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bvk.groups@gmail.com>) id 1R9oip-00042o-Mx
	for grub-devel@gnu.org; Fri, 30 Sep 2011 21:50:36 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:50102)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bvk.groups@gmail.com>) id 1R9oip-00042k-B8
	for grub-devel@gnu.org; Fri, 30 Sep 2011 21:50:35 -0400
Received: by bkbzs2 with SMTP id zs2so2763728bkb.0
	for <grub-devel@gnu.org>; Fri, 30 Sep 2011 18:50:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=BMCuU09sDiXUwkZh/bwDj4t8nfMfydoXSovYvpe542k=;
	b=SKwsQCON8BODcAw4Kb6lgKiLgj58sqdND4UOdJkkbcsa7kdi+2ZiqdWZw6F5sCqg9j
	p8L+pljq7khJLBQ2yh32uZeGOZNJkLbrYAwqlin3Q6RC5CbepWbAxgclg2csXLzYXYQd
	alHv7GMgCJqMZISOot6Sj6HQWapD+9GFb2sXE=
Received: by 10.204.138.202 with SMTP id b10mr5568298bku.188.1317433832523;
	Fri, 30 Sep 2011 18:50:32 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.204.70.19 with HTTP; Fri, 30 Sep 2011 18:50:12 -0700 (PDT)
In-Reply-To: <4E842FEE.2050605@gmail.com>
References: <CAEZW3V3yXRDSWF4aSsE7CDaDy6_ZMVTfQA8VkxNayNteg=3m9g@mail.gmail.com>
	<4E842FEE.2050605@gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
Date: Fri, 30 Sep 2011 18:50:12 -0700
Message-ID: <CAEZW3V1O7guFhvD4A3YtLsBVWfxMFKXFJi+HvPtUzxFoVNELsg@mail.gmail.com>
Subject: Re: [PATCH] Use Autogen macros to reduce Makefile.tpl size
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.41
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 01 Oct 2011 01:50:37 -0000

Committed.


thanks,
bvk.chaitanya


2011/9/29 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 27.08.2011 03:15, BVK Chaitanya wrote:
>> Hi,
>>
>>
>> Attached patch removes lots of repeated Autogen code snippets from
>> Makefile.tpl with the help of Autogen macros. =A0This reduces the
>> Makefile.tpl size from 9MB to less than 2MB.
>>
>>
>>
> Go ahead
>> thanks,
>> bvk.chaitanya
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> --
> Regards
> Vladimir '=F6-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

