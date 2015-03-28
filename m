Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YbvrS-0000By-WC
	for mharc-grub-devel@gnu.org; Sat, 28 Mar 2015 14:53:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43179)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1YbvrQ-0000BP-B7
	for grub-devel@gnu.org; Sat, 28 Mar 2015 14:53:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1YbvrL-0006bt-76
	for grub-devel@gnu.org; Sat, 28 Mar 2015 14:53:32 -0400
Received: from che.mayfirst.org ([209.234.253.108]:47504)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1YbvrL-0006bb-36
	for grub-devel@gnu.org; Sat, 28 Mar 2015 14:53:27 -0400
Received: from fifthhorseman.net (ool-6c3a0662.static.optonline.net
	[108.58.6.98])
	by che.mayfirst.org (Postfix) with ESMTPSA id 801A8F985;
	Sat, 28 Mar 2015 14:53:23 -0400 (EDT)
Received: by fifthhorseman.net (Postfix, from userid 1000)
	id 3AA042187F; Sat, 28 Mar 2015 11:04:33 -0500 (CDT)
From: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
To: =?utf-8?Q?Vladimir_'=CF=86-coder=2Fphcoder'_Serbinenko?=
	<phcoder@gmail.com>, The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] use stock embedded timestamp 2015-01-01T0000+0000
In-Reply-To: <55154CBE.5080506@gmail.com>
References: <54C158D3.9090806@gmail.com>
	<1427052791-7985-1-git-send-email-dkg@fifthhorseman.net>
	<55154CBE.5080506@gmail.com>
User-Agent: Notmuch/0.18.2 (http://notmuchmail.org) Emacs/24.4.1
	(x86_64-pc-linux-gnu)
Date: Sat, 28 Mar 2015 12:04:33 -0400
Message-ID: <87sicpt8fi.fsf@alice.fifthhorseman.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 209.234.253.108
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
X-List-Received-Date: Sat, 28 Mar 2015 18:53:33 -0000

On Fri 2015-03-27 08:27:42 -0400, Vladimir '=CF=86-coder/phcoder' Serbine=
nko wrote:
>> @@ -1856,7 +1859,7 @@ grub_install_generate_image (const char *dir, co=
nst char *prefix,
>>   	head->magic =3D image_target->bigendian ? grub_host_to_target16 (0x=
160)
>>   	  : grub_host_to_target16 (0x166);
>>   	head->nsec =3D grub_host_to_target16 (1);
>> -	head->time =3D grub_host_to_target32 (0);
>> +	head->time =3D grub_host_to_target32 (STABLE_EMBEDDING_TIMESTAMP);
> I dropped this hunk as it's just changing one const to another.
>>   	head->opt =3D grub_host_to_target16 (0x38);
>>   	head->flags =3D image_target->bigendian
>>   	  ? grub_host_to_target16 (0x207)

Sure, that's fine with me.  I supplied it there so that we could say
"any grub image on any platform with an embedded timestamp will use the
same timestamp", but if you don't think that's a necessary or useful
statement to make, i have no interest in pushing it separately.

My main goal is image reproducibility, and the MIPS_ARC builds were
already reproducible.  Thanks for adopting the fixed timestamp for the
other two platforms!

          --dkg

