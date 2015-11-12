Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zwq09-0002eB-JN
	for mharc-grub-devel@gnu.org; Thu, 12 Nov 2015 06:25:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58098)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@gmail.com>) id 1Zwq03-0002Y0-85
	for grub-devel@gnu.org; Thu, 12 Nov 2015 06:25:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@gmail.com>) id 1Zwpzz-0002lB-D7
	for grub-devel@gnu.org; Thu, 12 Nov 2015 06:25:07 -0500
Received: from mail-ob0-x22f.google.com ([2607:f8b0:4003:c01::22f]:34974)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@gmail.com>) id 1Zwpzz-0002kx-9m
	for grub-devel@gnu.org; Thu, 12 Nov 2015 06:25:03 -0500
Received: by obbnk6 with SMTP id nk6so43909206obb.2
	for <grub-devel@gnu.org>; Thu, 12 Nov 2015 03:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=upomZxxFxrKHHtAt4T6G7g8p869oiNG6/INHC+5C/s4=;
	b=t1G1WypeBYNhyY5vv3bTwM9MriPwD7DeMFQlp3/HpMl6m0kHbMzPfXyff0TFBWORr4
	1367c5IFLy3+k8+Z1EMVvw1TeVUfHMkRmephg/Wc4sJ6vY91reiPakEaYPQ426/v8NOR
	8TbuvB1ZH8+BD/NTLyRSALO8QHNrZpNuJBcrPBvEorkyoCx1gWK0zdq+ofpwrGTIzAmz
	tRvcw8nSOQD2cybJRhebpmDmUiIUCETGpO2LmMWxAX1nv7sI8RUKb714nIqQ2WdACjne
	+e1CnHqaV4yVf9a3xamCC2wtduIYxJdHRIB7OkdPi4wvIDFFlWOC8DlVB5u1k6dV8Sca
	BZvQ==
X-Received: by 10.182.129.41 with SMTP id nt9mr8345958obb.27.1447327502782;
	Thu, 12 Nov 2015 03:25:02 -0800 (PST)
MIME-Version: 1.0
Received: by 10.202.55.65 with HTTP; Thu, 12 Nov 2015 03:24:43 -0800 (PST)
In-Reply-To: <CAEaD8JOd6tdafACK+rKOUSa9HoYpf363P3HS37cdvjo_K1wSNQ@mail.gmail.com>
References: <1447288572-10921-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
	<CAEaD8JOd6tdafACK+rKOUSa9HoYpf363P3HS37cdvjo_K1wSNQ@mail.gmail.com>
From: Paulo Flabiano Smorigo <pfsmorigo@gmail.com>
Date: Thu, 12 Nov 2015 09:24:43 -0200
Message-ID: <CABaM_XtXF5rh=mxPGZx-j2vFoEoMxfZzhfbOZTrTQVT+iD8GWw@mail.gmail.com>
Subject: Re: [PATCH v5] ofdisk: add sas disks to the device list
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22f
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
X-List-Received-Date: Thu, 12 Nov 2015 11:25:12 -0000

On Wed, Nov 11, 2015 at 11:39 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Other than small comment inline go ahead
>
> Le 12 nov. 2015 1:36 AM, "Paulo Flabiano Smorigo"
> <pfsmorigo@linux.vnet.ibm.com> a =C3=A9crit :
>
>>
>
>> Changes:
>
>> - using sizeof ("/disk@7766554433221100");
>
>> - grub_uint64_t *table;
>
>> +          grub_snprintf (bufptr, sizeof ("/disk@7766554433221100"),
>
>> +                        "/disk@%" PRIxGRUB_UINT64_T, *(table + i));
>
> table[i] is cleaner

Changed and commited:
http://git.savannah.gnu.org/cgit/grub.git/commit/?id=3Dc899d9f42c543939abc9=
2d79c9729d429740492e

Thanks!

>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

