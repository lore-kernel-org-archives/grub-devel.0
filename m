Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cWEqq-0001bE-1k
	for mharc-grub-devel@gnu.org; Tue, 24 Jan 2017 23:06:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44592)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthew.garrett@coreos.com>) id 1cWEqn-0001Z3-Tq
	for grub-devel@gnu.org; Tue, 24 Jan 2017 23:06:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthew.garrett@coreos.com>) id 1cWEqm-00058N-Vz
	for grub-devel@gnu.org; Tue, 24 Jan 2017 23:06:25 -0500
Received: from mail-vk0-x22c.google.com ([2607:f8b0:400c:c05::22c]:35277)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <matthew.garrett@coreos.com>)
	id 1cWEqm-000587-SO
	for grub-devel@gnu.org; Tue, 24 Jan 2017 23:06:24 -0500
Received: by mail-vk0-x22c.google.com with SMTP id x75so126418283vke.2
	for <grub-devel@gnu.org>; Tue, 24 Jan 2017 20:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=coreos.com; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=+LbUyLoUBTxHTD2fl6WOX7F9RqX/XvLHjf1o69S92YU=;
	b=UFR597urPiQqDbasYPc+RvBrr8e+YpuNuk+oK6mLLn1dpWBpTvpUZN7k+qPxblHJKw
	RdRF2qi8qbZ4+EQhlamM1i6UvFv+KdD8ZnyWR4vP6nytBZv+98nLdk37NV4vG4iotZNN
	mbaqQZy9Rilc1qlVqRkyqBY8GuSH8vfxvEzOE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=+LbUyLoUBTxHTD2fl6WOX7F9RqX/XvLHjf1o69S92YU=;
	b=jvXZd3hbKJz1kWC2oFQySaAXprXc4iDYrajueUPM5GeQLzBziFLMi5IsG8IBT4BVd1
	fh4dv9d/dEeu9gghEY+4W1TswHXd0P2c659d1LFfn5/kUClmEZ4EBX1GbR6gaiWjaE4G
	T/tyjbXjBKkAYPLuBeMEhSiudaTwSxZ7r01AKnNQQ0NMBtxfTIrhzZ8LyboEsM3ozE9f
	4qss7MKyPRwz3AnNLwwRNSBE4aYGPbQoQ6hxz3DF6PWKYhTJ1MsNI1FlEoG/g75hFCFS
	W2WcWsgLm2lelt7U4eppV5mfgNrHqUuepGK5Yh8+crPW1nHHxxzKARaW/vrb5JRXLhwr
	xH9A==
X-Gm-Message-State: AIkVDXIHYwAFShNZlGhgDkJ+zZqBSLuzXdis0sblbDJbApxdyu+8TstHinuadbWuIzqc6Y8yRkDQ5aWl0xxjNWv2
X-Received: by 10.31.80.70 with SMTP id e67mr4774205vkb.109.1485317180639;
	Tue, 24 Jan 2017 20:06:20 -0800 (PST)
MIME-Version: 1.0
Received: by 10.103.148.26 with HTTP; Tue, 24 Jan 2017 20:06:20 -0800 (PST)
In-Reply-To: <f3b6b1cf-5266-de41-6956-156671776404@gmail.com>
References: <20170124003601.24612-1-mjg59@coreos.com>
	<20170124003601.24612-5-mjg59@coreos.com>
	<411c7ef8-85a2-afd8-7446-0fd8d3d98616@gmail.com>
	<CAPeXnHvEWz_3Dwmkqn+y3SBRKuQB=SdBK+4x-NmZnc1LbGagJA@mail.gmail.com>
	<f3b6b1cf-5266-de41-6956-156671776404@gmail.com>
From: Matthew Garrett <mjg59@coreos.com>
Date: Tue, 24 Jan 2017 20:06:20 -0800
Message-ID: <CAPeXnHsLX8G+YmFm_XrgxiZKjkZ0RR8TKZ2bMqunft4RerofCw@mail.gmail.com>
Subject: Re: [PATCH 4/4] Allow protocol to be separated from host with a
	semicolon
To: Andrei Borzenkov <arvidjaar@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::22c
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 25 Jan 2017 04:06:26 -0000

On Tue, Jan 24, 2017 at 7:48 PM, Andrei Borzenkov <arvidjaar@gmail.com> wro=
te:
> 24.01.2017 23:50, Matthew Garrett =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> On Mon, Jan 23, 2017 at 8:02 PM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>>> 24.01.2017 03:36, Matthew Garrett =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>>> Some DHCP servers (such as dnsmasq) tokenise parameters with commas, m=
aking
>>>> it impossible to pass boot files with commas in them. Allow using a
>>>
>>> grub_net_open() operates on devices, not files. Please give more detail=
s
>>> about your problem.
>>
>> The DHCP server will return a string in the boot_file field. If you
>> want to indicate that this file should be obtained over http, the
>> easiest way to handle this is to provide a boot file in the form
>> (http,host)filename. Unfortunately dnsmasq uses commas to tokenise its
>> configuration parameters and there appears to be no way to override
>> that, which makes it impossible to provide a boot file in this form.
>> Allowing the use of an alternative character avoids this problem.
>>
>
> This won't work because (http,host) will never be interpreted as device
> in current code so you need to support this first before this patch can
> even be considered. Also I am not convinced that arbitrary changing
> syntax is good idea.

I don't understand - grub_net_open_real() already handles this case:

  else
    {
      const char *comma;
      comma =3D grub_strchr (name, ',');
      if (comma)
        {
          protnamelen =3D comma - name;
          server =3D comma + 1;
          protname =3D name;
        }
      else
        {
          protnamelen =3D grub_strlen (name);
          server =3D grub_net_default_server;
          protname =3D name;
        }


> You already can set $prefix when generating image. Why is it not enough?

Because we ship prebuilt images but don't know what IP addresses users
will be using for their deployment servers.

