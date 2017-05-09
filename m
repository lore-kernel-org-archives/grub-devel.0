Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d80ig-00050x-2X
	for mharc-grub-devel@gnu.org; Tue, 09 May 2017 04:42:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52255)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1d80ie-0004zk-3c
	for grub-devel@gnu.org; Tue, 09 May 2017 04:42:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1d80id-0002BM-8V
	for grub-devel@gnu.org; Tue, 09 May 2017 04:42:08 -0400
Received: from mail-it0-x22c.google.com ([2607:f8b0:4001:c0b::22c]:38248)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <fu.wei@linaro.org>) id 1d80id-0002Ay-1m
	for grub-devel@gnu.org; Tue, 09 May 2017 04:42:07 -0400
Received: by mail-it0-x22c.google.com with SMTP id e65so52612746ita.1
	for <grub-devel@gnu.org>; Tue, 09 May 2017 01:42:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=qUOzp0re1E3oCvVM6xUBkOyUzU/P3gYTMIS+6PBoW2g=;
	b=Z7U315cvK6T2YtMVqXJyvu1Cra8egXeJVId58fcN99eu6VVsSDs4qhVn5Gxd6dp8IY
	lP5LPoyTAqktA99w6z2mclj2HFTagQPCUjg7z9c1C87jGFKVcRGnYFE65OqzekWBnwVQ
	71XaLF+t+8mdVh3rLcyNYL+PuePkfq3OGyea8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=qUOzp0re1E3oCvVM6xUBkOyUzU/P3gYTMIS+6PBoW2g=;
	b=jkrAHBH0NgwnvHcgm7PRKn9vmFeeVWSGAdNxrTskQd/00N5WOFz4RLBoLNs1zoGaQC
	Npp71tz6YfKcamrkaurwcWNBgJsS/vUVYzi44KO6Dg1YxQ4PTtEtmImicyNmfy7x+Nbp
	2lrhuJdlDjyjSgTzycisALFL3CMCn8HTCNPfjRA3aeAU4xLe4i77ft5c3QoWqCymjMu0
	w4odK6uZ38B+JgPBOpxJ8gipc6d9qDif6zCwDh0C/EP+IMxFpMSzdUWnxcYcy/g2iwnQ
	6Yp+a0sfnZaQ7cUhpMXG5cWgPbj3fzrRvoHBzbIHCPmwhNyb06ZP2ANxZP0/hw7xfHyK
	Ms/g==
X-Gm-Message-State: AODbwcAQsY1tEi6UP2nbm/WPdB4FSHtPuqR6uKQ/2niUiZDOFeSicGMc
	NIcxMqFk/1ZRUAN1KkKEs1fVfOARlYFl
X-Received: by 10.36.23.6 with SMTP id 6mr215248ith.40.1494319326041; Tue, 09
	May 2017 01:42:06 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.79.154.71 with HTTP; Tue, 9 May 2017 01:42:05 -0700 (PDT)
In-Reply-To: <CAEaD8JN8cSOKSNqpjWFhgVu5f0c6efi0nqjsW7hyy65GiuH8Hg@mail.gmail.com>
References: <20170502070627.11389-1-fu.wei@linaro.org>
	<20170502070627.11389-2-fu.wei@linaro.org>
	<CAEaD8JN8cSOKSNqpjWFhgVu5f0c6efi0nqjsW7hyy65GiuH8Hg@mail.gmail.com>
From: Fu Wei <fu.wei@linaro.org>
Date: Tue, 9 May 2017 16:42:05 +0800
Message-ID: <CADyBb7sHAUG-8OWBpoiac=BtkTaNqF-2XPi3odYjYJ1JUrkgAg@mail.gmail.com>
Subject: Re: [PATCH v7 1/3] arm64: add "--nounzip" option support in
	xen_module command
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: Daniel Kiper <dkiper@net-space.pl>,
	The development of GNU GRUB <grub-devel@gnu.org>, arvidjaar@gmail.com, 
	Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>,
	Ian Campbell <Ian.Campbell@citrix.com>, 
	Julien Grall <julien.grall@arm.com>, xen-devel@lists.xensource.com, 
	Jon Masters <jcm@redhat.com>, Leif Lindholm <leif.lindholm@linaro.org>, 
	Stefano Stabellini <sstabellini@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c0b::22c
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
X-List-Received-Date: Tue, 09 May 2017 08:42:09 -0000

Hi Vladimir,

On 9 May 2017 at 14:56, Vladimir 'phcoder' Serbinenko <phcoder@gmail.com> w=
rote:
>
>
> Le Tue, May 2, 2017 =C3=A0 9:06 AM, <fu.wei@linaro.org> a =C3=A9crit :
>>
>> From: Fu Wei <fu.wei@linaro.org>
>>
>> This patch adds "--nounzip" option support in order to
>> be compatible with the module command of multiboot on other architecture=
,
>> by this way we can simplify grub-mkconfig support code.
>>
>> This patch also allow us to use zip compressed module(like Linux kernel
>> "vmlinuz*" for Dom0).
>>
>> Signed-off-by: Fu Wei <fu.wei@linaro.org>
>> ---
>>  grub-core/loader/arm64/xen_boot.c | 17 +++++++++++++++++
>>  1 file changed, 17 insertions(+)
>>
>> diff --git a/grub-core/loader/arm64/xen_boot.c
>> b/grub-core/loader/arm64/xen_boot.c
>> index a914eb8..0878364 100644
>> --- a/grub-core/loader/arm64/xen_boot.c
>> +++ b/grub-core/loader/arm64/xen_boot.c
>> @@ -20,6 +20,7 @@
>>  #include <grub/charset.h>
>>  #include <grub/command.h>
>>  #include <grub/err.h>
>> +#include <grub/env.h>
>
> This looks like spurious hunk.

Yes, we don't need this headfile to build xen_boot.
will delete it
Thanks,

>>
>>  #include <grub/file.h>
>>  #include <grub/fdt.h>
>>  #include <grub/list.h>
>> @@ -379,6 +380,20 @@ grub_cmd_xen_module (grub_command_t cmd
>> __attribute__((unused)),
>>
>>    struct xen_boot_binary *module =3D NULL;
>>    grub_file_t file =3D 0;
>> +  int nounzip =3D 0;
>> +
>> +  if (!argc)
>> +    {
>> +      grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
>> +      goto fail;
>> +    }
>> +
>> +  if (grub_strcmp (argv[0], "--nounzip") =3D=3D 0)
>> +    {
>> +      argv++;
>> +      argc--;
>> +      nounzip =3D 1;
>> +    }
>>
>>    if (!argc)
>>      {
>> @@ -403,6 +418,8 @@ grub_cmd_xen_module (grub_command_t cmd
>> __attribute__((unused)),
>>
>>    grub_dprintf ("xen_loader", "Init module and node info\n");
>>
>> +  if (nounzip)
>> +    grub_file_filter_disable_compression ();
>>    file =3D grub_file_open (argv[0]);
>>    if (!file)
>>      goto fail;
>> --
>> 2.9.3
>>
>



--=20
Best regards,

Fu Wei
Software Engineer
Red Hat

