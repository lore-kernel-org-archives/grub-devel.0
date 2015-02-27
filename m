Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YRJgz-0005eO-3t
	for mharc-grub-devel@gnu.org; Fri, 27 Feb 2015 07:06:53 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39567)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YRJgt-0005Xs-2G
	for grub-devel@gnu.org; Fri, 27 Feb 2015 07:06:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YRJgs-0000Th-6e
	for grub-devel@gnu.org; Fri, 27 Feb 2015 07:06:47 -0500
Received: from mail-qa0-x230.google.com ([2607:f8b0:400d:c00::230]:42659)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YRJgs-0000Td-2b
	for grub-devel@gnu.org; Fri, 27 Feb 2015 07:06:46 -0500
Received: by mail-qa0-f48.google.com with SMTP id dc16so12280634qab.7
	for <grub-devel@gnu.org>; Fri, 27 Feb 2015 04:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=fl36Zh/gknpNXv3i6UHaUuJR5KVaWnQKhrlXvYoapoo=;
	b=BV+/MnPY3dK4Yy+OMRtLI7DO6d/zEnc0TIrO9hWMzJpmnvuKlEI4IdOqPOY0G8eXhL
	Y3e2b8aBFhH2lvT8EXDjnf5a2yyVDapf5Niji7SJWf1BoUMZv+EGyIsvPFVJv2AJzuK/
	ULep3Brvt89/3T55raqHQ6oF+AdA/HNYXNrOM5Tc69/2664+PUrV8pkXnUc/Ds+C0lLI
	W8SXizykhTFF/YRyavnWoQAuV51UwoT026W1Il2btK7RgBvn6+3pXOl+m3jLdgyOt0G8
	aAgl39v7WgYtuZIMfjqaSHD94Z8cNHasLrB4Ew+zKkIHKqyzWCBPCK2SW0DRDEXbKkwH
	CdDQ==
MIME-Version: 1.0
X-Received: by 10.140.239.150 with SMTP id k144mr28611931qhc.77.1425038805416; 
	Fri, 27 Feb 2015 04:06:45 -0800 (PST)
Received: by 10.140.142.207 with HTTP; Fri, 27 Feb 2015 04:06:45 -0800 (PST)
In-Reply-To: <54F05B72.3060503@gmail.com>
References: <CAG1y0sfR63XLP5dxoZjiBxFLEnoqv+-6HKAh-0G40TF21=y_qA@mail.gmail.com>
	<54F05B72.3060503@gmail.com>
Date: Fri, 27 Feb 2015 15:06:45 +0300
Message-ID: <CAA91j0WpL3WUvu3gfiu=qZYrn3v08Mk=VvvMY1A9K3nS0FqMEA@mail.gmail.com>
Subject: Re: [PATCH] grub-extras/lua: add fs label to grub.enum_device
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::230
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
X-List-Received-Date: Fri, 27 Feb 2015 12:06:51 -0000

On Fri, Feb 27, 2015 at 2:56 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 27.02.2015 12:47, Fajar A. Nugraha wrote:
>>
>> +  lua_pushstring (state, label);
>
> What happens if label is NULL?
>

In all cases if grub could mount filesystem it returns strdup(label).
Is it possible that mount fails without setting grub_errno? If yes, it
is probably a bug.

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

