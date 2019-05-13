Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hQHg1-00084J-HS
	for mharc-grub-devel@gnu.org; Mon, 13 May 2019 16:36:01 -0400
Received: from eggs.gnu.org ([209.51.188.92]:44016)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jacob.kroon@gmail.com>) id 1hQHfz-00084C-Fa
	for grub-devel@gnu.org; Mon, 13 May 2019 16:36:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jacob.kroon@gmail.com>) id 1hQHfx-00045x-2V
	for grub-devel@gnu.org; Mon, 13 May 2019 16:35:59 -0400
Received: from mail-it1-x142.google.com ([2607:f8b0:4864:20::142]:56176)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <jacob.kroon@gmail.com>)
	id 1hQHfw-000454-UX
	for grub-devel@gnu.org; Mon, 13 May 2019 16:35:57 -0400
Received: by mail-it1-x142.google.com with SMTP id q132so1311724itc.5
	for <grub-devel@gnu.org>; Mon, 13 May 2019 13:35:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=aEEyUKVFQCVaKxSFLmMJpXOrtAoDxGkEchtAQ1ok6dQ=;
	b=VmamFu8f4IDRypiW1X7z40jcHjf1RS247n/qMp9jOHYrrbvQ+levEUC17rLdi1a5aW
	u54s2Yi59JDKuHikUY00YAklSQYo/1WQHryBPRGbFS6VCFfbUkC+byVES6IURyrkxC5r
	UZQkRsQ3Z9A4jEGfn4tj20pzSuSypj4X8pSOIh0vYUKbMJbO8gYgklNs0O8c5eq0cMKT
	2Y6FzvLq9SKEzTFcUQ1Xy2oERsLGi5KKkwrxA/cGlPaOsrMuaxfS5p8csNUjdtC8lUEX
	v8eeIMZ0YXs0obYziGhRnIxuJBjnqOhJglNVw9qIJeaqF95RLt1JZP6SEs5etwukBbyY
	7jsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=aEEyUKVFQCVaKxSFLmMJpXOrtAoDxGkEchtAQ1ok6dQ=;
	b=tWHGJO34pjg9GeB/Pu7Ug1C/s/oB3JLJuD9Ggv2yuRrxbe7nD+Y9rmzNL8/smaPXgK
	fOBRARCX9jQqH2LgPz1ehPUmKTGng1bioBR3B4s2NF430BwB0H7jS+TzH/P2cx43XmMK
	W4Snmceo1CWFBuZ+O5eL4BpHMgHTPP+ye48sCDRYrUbHg20Y2PLP9ApDQi7As//j0unr
	wXLNY+0CD1d+Kh5d1LWVL3Pm3iS5TZkAyzeqpQnKrqGtnZXyGOn9oLu0mpLRi1pprHXX
	pk0pHvkAMopid5qX0q5BsmZSYgH9yPBdoF7FC02i7whjBfrcw9T1SljfPuw6Ey1DvHbq
	0z5g==
X-Gm-Message-State: APjAAAVW6ESKFkpBgEq5UeNLEM1F7Gq5IBmoG0u/EFZ2N7RqiEjFCTZ4
	R7twXiZEVCHUseEw4JX61bK1GmaL4elspSebDIScjA==
X-Google-Smtp-Source: APXvYqwtLCS35cOf8UcbFLTxsStgJ9t1aKWh1fRLYCHakebywdTn8ATOa9b7SkEQAQ6UhYVXnOs+K3RVqk+j8Ntdaa4=
X-Received: by 2002:a05:660c:404:: with SMTP id c4mr870328itk.60.1557779755855;
	Mon, 13 May 2019 13:35:55 -0700 (PDT)
MIME-Version: 1.0
References: <20190513133222.2373-1-jacob.kroon@gmail.com>
	<CAEaD8JOnMmhq4qR979iwu2Pr1AvBACSDZuZ5Dhe_5=o3KPgEVw@mail.gmail.com>
In-Reply-To: <CAEaD8JOnMmhq4qR979iwu2Pr1AvBACSDZuZ5Dhe_5=o3KPgEVw@mail.gmail.com>
From: Jacob Kroon <jacob.kroon@gmail.com>
Date: Mon, 13 May 2019 22:35:44 +0200
Message-ID: <CAPbeDCmdi0x4QQtz5nj4kTU5=6oKGDAbUbXTZb9QtkysKCsReg@mail.gmail.com>
Subject: Re: [PATCH v5] probe: Support probing for GPT partition UUID with -g
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::142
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
X-List-Received-Date: Mon, 13 May 2019 20:36:00 -0000

Hi Vladimir,

On Mon, May 13, 2019 at 10:11 PM Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
> Ideally the option shouldn't be specific to GPT as other partmaps also have stable IDs. I think it's better not to have short option at all
>

Ok, I have some questions below.

> On Mon, 13 May 2019, 20:33 Jacob Kroon, <jacob.kroon@gmail.com> wrote:
>>
>> Linux supports root=PARTUUID=<partuuid> boot argument, so add
>> support for probing it. Compared to the fs UUID, the partition
>> UUID does not change when reformatting a partition.
>>
>> Signed-off-by: Jacob Kroon <jacob.kroon@gmail.com>
>> ---
>>  docs/grub.texi             |  2 +-
>>  grub-core/commands/probe.c | 34 ++++++++++++++++++++++++++++++++++
>>  2 files changed, 35 insertions(+), 1 deletion(-)
>>
>> Changes since v4:
>>  * Do endianess byte-swapping on the fly when formatting string
>>
>> diff --git a/docs/grub.texi b/docs/grub.texi
>> index 308b25074..d85818744 100644
>> --- a/docs/grub.texi
>> +++ b/docs/grub.texi
>> @@ -4771,7 +4771,7 @@ a rest.
>>  @node probe
>>  @subsection probe
>>
>> -@deffn Command probe [@option{--set} var] @option{--driver}|@option{--partmap}|@option{--fs}|@option{--fs-uuid}|@option{--label} device
>> +@deffn Command probe [@option{--set} var] @option{--driver}|@option{--partmap}|@option{--fs}|@option{--fs-uuid}|@option{--label}|@option{--part-uuid} device
>>  Retrieve device information. If option @option{--set} is given, assign result
>>  to variable @var{var}, otherwise print information on the screen.
>>  @end deffn
>> diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
>> index 95d272287..b26cbe2cc 100644
>> --- a/grub-core/commands/probe.c
>> +++ b/grub-core/commands/probe.c
>> @@ -24,6 +24,7 @@
>>  #include <grub/device.h>
>>  #include <grub/disk.h>
>>  #include <grub/partition.h>
>> +#include <grub/gpt_partition.h>
>>  #include <grub/net.h>
>>  #include <grub/fs.h>
>>  #include <grub/file.h>
>> @@ -45,6 +46,7 @@ static const struct grub_arg_option options[] =
>>      {"fs",             'f', 0, N_("Determine filesystem type."), 0, 0},
>>      {"fs-uuid",                'u', 0, N_("Determine filesystem UUID."), 0, 0},
>>      {"label",          'l', 0, N_("Determine filesystem label."), 0, 0},
>> +    {"part-uuid",      'g', 0, N_("Determine GPT partition UUID."), 0, 0},

Is "part-uuid" ok ? I guess I should remove "GPT" from the help text ?

I've seen both 0 and -1 being passed as short option, do they both
mean "no short option", or is there a preference which to use in this
case ?

/Jacob

