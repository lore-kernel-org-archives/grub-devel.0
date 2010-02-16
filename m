Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NhUkS-0008NC-5D
	for mharc-grub-devel@gnu.org; Tue, 16 Feb 2010 16:14:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NhUkQ-0008L5-O8
	for grub-devel@gnu.org; Tue, 16 Feb 2010 16:14:22 -0500
Received: from [140.186.70.92] (port=54768 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NhUkP-0008In-FE
	for grub-devel@gnu.org; Tue, 16 Feb 2010 16:14:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1NhUkO-0001Pc-Mx
	for grub-devel@gnu.org; Tue, 16 Feb 2010 16:14:21 -0500
Received: from mail-fx0-f215.google.com ([209.85.220.215]:38443)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1NhUkO-0001PR-Hs
	for grub-devel@gnu.org; Tue, 16 Feb 2010 16:14:20 -0500
Received: by fxm7 with SMTP id 7so6856694fxm.8
	for <grub-devel@gnu.org>; Tue, 16 Feb 2010 13:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ZZTUi0f+5QaiFp29NttD/jSB0tbMOhtItpQGWex+vMM=;
	b=EIeChU5x7aADlpNCDXqVsXDWfpBS6CzNCPPPN0vAN7j63a9sgpWAL9w+etGGTXORer
	ugi9j6RfSX0xhyHgE2pFtK28nDTS1kTjFzX6qTD5QYMordm+vCxVSleCwf53WAj9/76J
	O3nLQvUJdbtDBgnXS9a8tvZsaD9nTuNgGNgCA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=viDeUtYLuIaQSr8OhbddVgjpVUPRCijJoQC8AevQ+WXEVO0uGZSUWP30OyicOJilgs
	mioDu1aJb9UGZZ09MmF1uCWuS2ivQLGi0W+8RBE9C6LQKmdCMWsIiC1GPty5Ps9kUc33
	iXjLy3ivip269AQ3H7aSMLsVmWOZe/jqdlNSI=
MIME-Version: 1.0
Received: by 10.239.193.5 with SMTP id g5mr811546hbi.3.1266354858073; Tue, 16 
	Feb 2010 13:14:18 -0800 (PST)
In-Reply-To: <a5d587fb1002161305w711b2ebct23acb08505e318@mail.gmail.com>
References: <a5d587fb0908280103s1aa2dc21gf0f6363d3bbdec6d@mail.gmail.com>
	<4B736F82.7010005@gmail.com>
	<a5d587fb1002160808r30f64be3sa865ff3cf2d42ff9@mail.gmail.com>
	<4B7AC60B.1060804@gmail.com>
	<a5d587fb1002161305w711b2ebct23acb08505e318@mail.gmail.com>
Date: Tue, 16 Feb 2010 15:14:17 -0600
Message-ID: <2e59e6971002161314u1c7f1545r5ae0c921ef31f16c@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFC] Framebuffer rotation patch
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
X-List-Received-Date: Tue, 16 Feb 2010 21:14:23 -0000

On Tue, Feb 16, 2010 at 3:05 PM, Michal Suchanek <hramrach@centrum.cz> wrot=
e:
> 2010/2/16 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
>> Michal Suchanek wrote:
>>>> With typeof macro this can be made type-neutral avoiding potential mis=
takes.
>>>> +static inline long
>>>> +grub_min (long x, long y)
>>>> +{
>>>> + =C2=A0if (x > y)
>>>> + =C2=A0 =C2=A0return y;
>>>> + =C2=A0else
>>>> + =C2=A0 =C2=A0return x;
>>>> +}
>>>> +
>>>>
>>>
>>> I don't see how typeof would be used. As I understand the docs it can
>>> only set types relative to something what is already defined (and in
>>> some cases actually dereference/call it) and there is nothing defined
>>> at the point these functions are declared to copy the type from.
>>>
>> #include <stdio.h>
>> #define swap(a,b) {typeof (a) mytemp ## __LINE__; mytemp ## __LINE__ =3D
>> b; b =3D a; a =3D mytemp ## __LINE__; }
>>
>
> Unlike inlines this pollutes the local namespace with unexpected
> identifiers.. Perhaps the temporary variable should be at least
> prefixed with an underscore or something.

The braces introduce a block and the variable goes out of scope, in
fact there's no need for __LINE__ because of this.


