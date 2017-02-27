Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ciD1M-0001vV-BZ
	for mharc-grub-devel@gnu.org; Sun, 26 Feb 2017 23:34:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56262)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ciD1K-0001vN-1g
	for grub-devel@gnu.org; Sun, 26 Feb 2017 23:34:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ciD1G-0001w9-VV
	for grub-devel@gnu.org; Sun, 26 Feb 2017 23:34:46 -0500
Received: from mail-lf0-x244.google.com ([2a00:1450:4010:c07::244]:33131)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1ciD1G-0001vJ-NS
	for grub-devel@gnu.org; Sun, 26 Feb 2017 23:34:42 -0500
Received: by mail-lf0-x244.google.com with SMTP id j2so5272946lfe.0
	for <grub-devel@gnu.org>; Sun, 26 Feb 2017 20:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=mY2qS9/JGX5hhvgofMM7jSKzyIA5do0z4MPFTfMGLnU=;
	b=RTOLMZwRDnukMeLG2Ox7vmkGb6GKAxRUI1R77wQB53/hhHbgwjgF3tvjPM1QavCDzr
	b634V4jvJWjVfJkQcLbLUZNJGSVLh7IlXmJyx5d9tCuZQYtnpFezvgpuyuZSmKo5AFCe
	B4ENMMIW2XUuZllFqzB/Mn1Xy5QNrMPTaRuA17M8vYARhq1IYkxfmVJ612TRYNHD8XRJ
	YZ5I22Ttxvz2rTW7TDiiDHz9CoKM152PmvBXEqK9ov5zOI2T/qQXpCZrSxCzsoUqN2cb
	CV0/LThr/5MZaYyOLXAG3RpeIthUYmMmoVkFBgBfV+26kTqHi7baPjIGN+OlisxYrDJ+
	NZSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=mY2qS9/JGX5hhvgofMM7jSKzyIA5do0z4MPFTfMGLnU=;
	b=IOaTXWB1UHEND5dJ+2Gvl43SamsCxfwXp/RQmL7BwIEPkrB9O3F4sSUD518ApXta6Y
	VMJi1TS2yJWm4x7AtM76lBUgjg1UNnv8FXmVL1TytY0m2+vl30jCgWnacXMxYcEjmI9y
	tn+eyS2e6uVOBpkNy946R3EkchStutIwZLplw04gBqMYriwLxFunCgUIEYxmXrrS3/LQ
	HZ9Am1t3SHhA6QxkDph0LUiYC4+2JjK9byafshM31XbZFjIPOp7Tcj3kFPgH+ubU5pxk
	QTPdsguEpIgm1LT1U9TFMxpsZ1iYUYNU1I1FitJ+atvxf/NH6wfbjP7ahfwV9D7GneT0
	D3Yg==
X-Gm-Message-State: AMke39mpGGr27f0ygPltM98jkD1IWjkFogYtUFIRqp8pHoPD1ipGfBOZYl2ZQzdJPi/gpA==
X-Received: by 10.46.33.158 with SMTP id h30mr3783619lji.53.1488170079730;
	Sun, 26 Feb 2017 20:34:39 -0800 (PST)
Received: from [192.168.1.6] (ppp109-252-90-129.pppoe.spdop.ru.
	[109.252.90.129]) by smtp.gmail.com with ESMTPSA id
	m7sm10209929ljb.24.2017.02.26.20.34.37 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 26 Feb 2017 20:34:37 -0800 (PST)
Subject: Re: [GRUB PARTUUID PATCH V3 1/5] Fix flex-2.6.3 incompatbility issue
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20170227002055.5829-1-nvinson234@gmail.com>
	<20170227002055.5829-2-nvinson234@gmail.com>
	<CAEaD8JNZ-Z91+oUjU-Lo41BaT59QeqzDcfScjVM_gK2hf0MTQw@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <1127530c-b8c7-8206-7255-cee5579610fc@gmail.com>
Date: Mon, 27 Feb 2017 07:34:36 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.7.0
MIME-Version: 1.0
In-Reply-To: <CAEaD8JNZ-Z91+oUjU-Lo41BaT59QeqzDcfScjVM_gK2hf0MTQw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::244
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
X-List-Received-Date: Mon, 27 Feb 2017 04:34:47 -0000

27.02.2017 03:28, Vladimir 'phcoder' Serbinenko пишет:
> Please explain why this patch is needed. I compile with 2.6.1 just fine
> 

There is bug introduced in flex 2.6.2 (I believe) and fixed in current
git, so in to be released 2.6.4. See

https://savannah.gnu.org/bugs/index.php?50093
https://github.com/westes/flex/issues/162

As this is really flex bug that is present only in specific version and
affects more than one project, I do not think we need special
workaround. We may mention in INSTALL to avoid these versions though.

> On Sun, Feb 26, 2017, 16:22 Nicholas Vinson <nvinson234@gmail.com> wrote:
> 
>> ---
>>  grub-core/script/yylex.l | 22 ++++++++++++++++++----
>>  1 file changed, 18 insertions(+), 4 deletions(-)
>>
>> diff --git a/grub-core/script/yylex.l b/grub-core/script/yylex.l
>> index 95b219170..3917904b4 100644
>> --- a/grub-core/script/yylex.l
>> +++ b/grub-core/script/yylex.l
>> @@ -31,10 +31,6 @@
>>  #pragma GCC diagnostic ignored "-Wunused-function"
>>  #pragma GCC diagnostic ignored "-Wsign-compare"
>>
>> -#define yyalloc(size, scanner)   (grub_malloc((size)))
>> -#define yyfree(ptr, scanner)   (grub_free((ptr)))
>> -#define yyrealloc(ptr, size, scanner) (grub_realloc((ptr), (size)))
>> -
>>  /*
>>   * As we don't have access to yyscanner, we cannot do much except to
>>   * print the fatal error.
>> @@ -327,6 +323,24 @@ POS_MULTILINE   {WORD}?\\\n
>>                  }
>>  %%
>>
>> +void *
>> +yyalloc(yy_size_t size, yyscan_t yyscanner)
>> +{
>>
> This is missing __attribute__ ((unused)) for second argument
> 
>> +  return grub_malloc(size);
>> +}
>> +
>> +void
>> +yyfree(void *ptr, yyscan_t yyscanner)
>> +{
>>
> Ditto
> 
>> +  return grub_free(ptr);
>> +}
>> +
>> +void *
>> +yyrealloc(void *ptr, yy_size_t size, yyscan_t yyscanner)
>> +{
>>
> Ditto
> 
>> +  return grub_realloc(ptr, size);
>> +}
>> +
>>  int
>>  yywrap (yyscan_t yyscanner)
>>  {
>> --
>> 2.12.0
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
> 
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 


