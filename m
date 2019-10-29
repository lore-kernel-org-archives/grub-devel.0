Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iPQrJ-00075I-9U
	for mharc-grub-devel@gnu.org; Tue, 29 Oct 2019 08:44:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48004)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iPQrG-00074b-Kj
 for grub-devel@gnu.org; Tue, 29 Oct 2019 08:44:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iPQrD-0006mK-Qi
 for grub-devel@gnu.org; Tue, 29 Oct 2019 08:44:21 -0400
Received: from mx1.redhat.com ([209.132.183.28]:58698)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iPQrD-0006le-I1
 for grub-devel@gnu.org; Tue, 29 Oct 2019 08:44:19 -0400
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested)
 by mx1.redhat.com (Postfix) with ESMTPS id 074094FCD9
 for <grub-devel@gnu.org>; Tue, 29 Oct 2019 12:44:18 +0000 (UTC)
Received: by mail-wr1-f69.google.com with SMTP id e25so8303742wra.9
 for <grub-devel@gnu.org>; Tue, 29 Oct 2019 05:44:17 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=pwzMhqUN/0c8WyudS5WFsdKrxKaw80Sctt90nDAQsFY=;
 b=XLohNcY7ChIN8MpZGj9vNvmIi8MonfidRtmaMRM8JMdVqL0lS4ilUxIBwUnzpnvxDV
 K+ZMTHjmtqUxrLTzs0/zAnMHWhwuDEEjEF4DAoCGUOje3Bm+oto26iA9dpn2vhCNZVSU
 kenf9nYzqPECoNdlWBhc+xf4pGgBGti8QYD9vU34vgUefT7/Usdr1umqftSs2V8vSgNm
 3fNdyEotE7B5fYh1QpC9YzHpIzYi+kXz88ifAMLVXuaLr2JNwg6d8NFYmjMS2DWV/JJ/
 rwZjiH8YkcZKLBhRnN6TkYX0pN42t1U0ibxRtbEt+aP0RnCbgaWVHQPOhKJdYRUyfm/w
 oIWg==
X-Gm-Message-State: APjAAAWTC9NHF95Vr7olli9zOYDhYxjRxIWrPaVP2ZqeQvXfke3J7o5i
 mzhXvjQejYAx/8xfVhQSsFVhUpJ+Ci2Ytp+XVX9EKwlehBIqPAI2Y9d8UE8DPpYP5uzVBTccTYC
 WLBuhNtYxWOA=
X-Received: by 2002:adf:fe90:: with SMTP id l16mr19351736wrr.81.1572353056702; 
 Tue, 29 Oct 2019 05:44:16 -0700 (PDT)
X-Google-Smtp-Source: APXvYqyzK6PG/JgwWzq2jc0a6mStntu7QL6962tlbUvmzqtoczKV+d8ROMoMnnlzHmwgcm+YVkIgnw==
X-Received: by 2002:adf:fe90:: with SMTP id l16mr19351709wrr.81.1572353056480; 
 Tue, 29 Oct 2019 05:44:16 -0700 (PDT)
Received: from [192.168.1.13] ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id p12sm15030388wrm.62.2019.10.29.05.44.15
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Oct 2019 05:44:15 -0700 (PDT)
Subject: Re: [PATCH v2 2/2] Make editenv chase symlinks including those across
 devices
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
 Jonathan Lebon <jlebon@redhat.com>, Adam Jackson <ajax@redhat.com>
References: <20191028131110.17464-1-javierm@redhat.com>
 <20191028131110.17464-2-javierm@redhat.com>
 <20191028161240.kf6ljjdr5bs3rjdz@tomti.i.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <1f7717d8-1e47-cce9-1da9-2ae476d54045@redhat.com>
Date: Tue, 29 Oct 2019 13:44:14 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.1.0
MIME-Version: 1.0
In-Reply-To: <20191028161240.kf6ljjdr5bs3rjdz@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 209.132.183.28
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 29 Oct 2019 12:44:23 -0000

Hello Daniel,

On 10/28/19 5:12 PM, Daniel Kiper wrote:
> On Mon, Oct 28, 2019 at 02:11:10PM +0100, Javier Martinez Canillas wrote:
>> From: Peter Jones <pjones@redhat.com>

[snip]

>>  grub_util_create_envblk_file (const char *name)
>>  {
>> +  int rc;
>>    FILE *fp;
>>    char *buf;
>>    char *namenew;
>> +  ssize_t size = 1;
>> +  char *rename_target = xstrdup (name);
> 
> What will happen if rename_target is NULL?
>

I've looked at this and it's not possible for rename_target to be NULL since
xstrdup() calls xmalloc() to allocate memory and this function already checks
if the returned pointer is NULL and calls grub_util_error() if that's the case
which exits after printing an error message.

So the code is correct and in fact I see that all xstrdup() callers (or for
any other x* function that makes allocations) don't check the return value.

>>    buf = xmalloc (DEFAULT_ENVBLK_SIZE);
>>
>> @@ -60,7 +64,58 @@ grub_util_create_envblk_file (const char *name)
>>    free (buf);
>>    fclose (fp);
>>
>> -  if (grub_util_rename (namenew, name) < 0)
>> -    grub_util_error (_("cannot rename the file %s to %s"), namenew, name);
>> +  while (1)
>> +    {
>> +      char *linkbuf;
>> +      ssize_t retsize;
>> +
>> +      linkbuf = xmalloc (size+1);
> 
> Please check for NULL here. And "size + 1". In general I will not accept

Ok, will add spaces around the + operator.

> any patch which does not check for NULL for malloc() et consortes.
>

Same, all callers of xmalloc() don't check this since as mentioned the function
already takes care of this.

>> +      retsize = grub_util_readlink (rename_target, linkbuf, size);
>> +      if (retsize < 0 && (errno == ENOENT || errno == EINVAL))
>> +	{
>> +	  free (linkbuf);
>> +	  break;
>> +	}
>> +      else if (retsize < 0)
>> +	{
>> +	  grub_util_error (_("cannot rename the file %s to %s: %m"), namenew, name);
>> +	  free (linkbuf);
>> +	  free (namenew);
>> +	  return;
>> +	}
>> +      else if (retsize == size)
>> +	{
>> +	  free (linkbuf);
>> +	  size += 128;
>> +	  continue;
>> +	}
>> +
>> +      linkbuf[retsize] = '\0';
>> +      if (linkbuf[0] == '/')
>> +        {
>> +          free (rename_target);
>> +          rename_target = linkbuf;
>> +        }
>> +      else
>> +        {
>> +          char *dbuf = xstrdup (rename_target);
> 
> What happens if dbuf is NULL?
>

Same than above.

>> +          const char *dir = dirname (dbuf);
> 
> Empty line please...
>

Ok.

>> +          free (rename_target);
>> +          rename_target = xasprintf ("%s/%s", dir, linkbuf);
> 
> NULL?
>

Same than above.

> Daniel
> 

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat

