Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aYppX-00026B-MK
	for mharc-grub-devel@gnu.org; Thu, 25 Feb 2016 01:55:19 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38587)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aYppW-00025y-3j
	for grub-devel@gnu.org; Thu, 25 Feb 2016 01:55:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aYppV-0001pd-Bb
	for grub-devel@gnu.org; Thu, 25 Feb 2016 01:55:18 -0500
Received: from mail-oi0-x22d.google.com ([2607:f8b0:4003:c06::22d]:35640)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aYppU-0001pP-UN
	for grub-devel@gnu.org; Thu, 25 Feb 2016 01:55:17 -0500
Received: by mail-oi0-x22d.google.com with SMTP id x21so33862185oix.2
	for <grub-devel@gnu.org>; Wed, 24 Feb 2016 22:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=y6R7hInCYWGHjRcY/EYKzob9+D/U3o7OldUtvubv898=;
	b=O30BURFhFB+wXKzmRTCJvzcJ6i4JU0EXlfcm9ZR+xm8Ti06LQLqCjhu47hfsxIi3BB
	3Ox1UVsVyrEvbdV04ObjV2X/+rCfC3nWkp2P247hmKzHM05FbN4DBnDMdLvvf5qfahGU
	BckjJ+cGjIOTvmcNCWs9OSYXb6TfLL0A9KvaA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=y6R7hInCYWGHjRcY/EYKzob9+D/U3o7OldUtvubv898=;
	b=JaBfAXmMA3PZSNZBOYt6LY5eQI6n2665tlGtA95JWi75QAkGJHzHq0j2mX5ljx40ef
	RhQrWHZtahZIx4U6VK018o+0jcp1Ftt2TzTj2mgkdjrT6/b54aiKPEX1I2je2srMzKn/
	ppV0MCq0B9bpHQFSXshjuRLiC/zU962YZwX3/N6vz0ZIyl9oLe/k8I0tcf4qauQGr6OY
	IQxVOL2wWgahHFzYcKr/ls/qXLcfyABUKyFs1OxDamoNvpk+avV23GxBYpDbkLL+eEb5
	n/d0m6AxoDlFdRmYL2mPyZnpCFGP4oj+hYtSvnXOyWrDQcc7vQyAEIwz3hrbTvFqy6qJ
	HUfg==
X-Gm-Message-State: AG10YORgjxkSBvx/y+5HPaYu9X9bElvPnrq1P6nMJKjhifpgoyS//1n8y6A2ZKU9JM2KdWEB9rTBA/NoSe8W1VqN
MIME-Version: 1.0
X-Received: by 10.202.49.138 with SMTP id x132mr34951139oix.106.1456383316231; 
	Wed, 24 Feb 2016 22:55:16 -0800 (PST)
Received: by 10.202.71.3 with HTTP; Wed, 24 Feb 2016 22:55:16 -0800 (PST)
In-Reply-To: <56CDF280.3040602@gmail.com>
References: <1456336901-25708-1-git-send-email-fu.wei@linaro.org>
	<1456336901-25708-2-git-send-email-fu.wei@linaro.org>
	<56CDF280.3040602@gmail.com>
Date: Thu, 25 Feb 2016 14:55:16 +0800
Message-ID: <CADyBb7vQbG_xjH7ETwxzkv2wMe33MZuo9ioRp=56kRoimfFPuA@mail.gmail.com>
Subject: Re: [PATCH 1/3] arm64: add grub_xen_boot env to indicate that we have
	xen_* commands
From: Fu Wei <fu.wei@linaro.org>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::22d
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	xen-devel@lists.xensource.com, Ian Campbell <Ian.Campbell@citrix.com>,
	Vladimir Serbinenko <phcoder@gmail.com>,
	Julien Grall <julien.grall@linaro.org>,
	Leif Lindholm <leif.lindholm@linaro.org>,
	Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>,
	Jon Masters <jcm@redhat.com>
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
X-List-Received-Date: Thu, 25 Feb 2016 06:55:18 -0000

Hi Andrei.

On 25 February 2016 at 02:12, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> 24.02.2016 21:01, fu.wei@linaro.org =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> From: Fu Wei <fu.wei@linaro.org>
>>
>> Signed-off-by: Fu Wei <fu.wei@linaro.org>
>> ---
>>  grub-core/loader/arm64/xen_boot.c | 8 ++++++++
>>  1 file changed, 8 insertions(+)
>>
>> diff --git a/grub-core/loader/arm64/xen_boot.c b/grub-core/loader/arm64/=
xen_boot.c
>> index 8ae43d7..ef03111 100644
>> --- a/grub-core/loader/arm64/xen_boot.c
>> +++ b/grub-core/loader/arm64/xen_boot.c
>> @@ -20,6 +20,7 @@
>>  #include <grub/charset.h>
>>  #include <grub/command.h>
>>  #include <grub/err.h>
>> +#include <grub/env.h>
>>  #include <grub/file.h>
>>  #include <grub/fdt.h>
>>  #include <grub/list.h>
>> @@ -490,10 +491,17 @@ GRUB_MOD_INIT (xen_boot)
>>      grub_register_command ("xen_module", grub_cmd_xen_module, 0,
>>                          N_("Load a xen module."));
>>    my_mod =3D mod;
>> +
>> +/* setup a env to indicate that
>> + * we have xen_* commands.
>> + */
>> +  grub_env_set ("grub_xen_boot", "y");
>> +  grub_env_export ("grub_xen_boot");
>>  }
>
> Please define feature for it, see grub-core/normal/main.c.

Thanks for your suggestion

>
>>
>>  GRUB_MOD_FINI (xen_boot)
>>  {
>>    grub_unregister_command (cmd_xen_hypervisor);
>>    grub_unregister_command (cmd_xen_module);
>> +  grub_env_unset ("grub_xen_boot");
>>  }
>>
>



--=20
Best regards,

Fu Wei
Software Engineer
Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
Ph: +86 21 61221326(direct)
Ph: +86 186 2020 4684 (mobile)
Room 1512, Regus One Corporate Avenue,Level 15,
One Corporate Avenue,222 Hubin Road,Huangpu District,
Shanghai,China 200021

