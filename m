Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iNfkp-0005MH-Tx
	for mharc-grub-devel@gnu.org; Thu, 24 Oct 2019 12:14:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47034)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <iripoll@disca.upv.es>) id 1iNewk-0006GP-AJ
 for grub-devel@gnu.org; Thu, 24 Oct 2019 11:22:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <iripoll@disca.upv.es>) id 1iNewh-0003XW-7k
 for grub-devel@gnu.org; Thu, 24 Oct 2019 11:22:41 -0400
Received: from smtpsal1.cc.upv.es ([158.42.249.61]:48024 helo=smtpsalv.upv.es)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <iripoll@disca.upv.es>)
 id 1iNewg-0003Vk-Oq
 for grub-devel@gnu.org; Thu, 24 Oct 2019 11:22:39 -0400
Received: from smtpx.upv.es (smtpxv.cc.upv.es [158.42.249.46])
 by smtpsalv.upv.es (8.14.7/8.14.7) with ESMTP id x9OFMShP002585
 (version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Thu, 24 Oct 2019 17:22:29 +0200
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=upv.es; s=default;
 t=1571930549; bh=PdCouuVTk8+cXGgjPwSTYhzZS0nCXhaZx8dEbOF5w8s=;
 h=Subject:To:Cc:References:From:Date:In-Reply-To:From;
 b=bNLvQFkt1JRlG+iZlRZCdz4CqBy/mIToq4JzPcp7JkMZR5QKeTSlmUzb/XEtLwSOu
 ZaKBiIbyOVDNvdGH3gQzbQ93F/Yw3BIW8e8QqfsMGwOZWGs4TibChCF5KCOgEXUiL6
 1EQh8/lBwfKkBFuXOpqf3SiQ9QjHpVxgFkAE2wC3iT5gfZ9kl5tfWqpsCAMlXwolG6
 7SsFhMBfswN8EFr4mg7/cNWxXHoOhF7h2aKwGKWc6kNzZi4w8ZW0y+DDDt0/vnGCLC
 9s1f1nrfmIJzFQrOFhtvbjEjArRTM6t9RNzdXsyhF4zIZ8+KSWi0PCYVTOR9TTGKbc
 hJ5IZVt8wHwow==
Received: from smtp.upv.es (smtpv.cc.upv.es [158.42.249.16])
 by smtpx.upv.es (8.14.7/8.14.7) with ESMTP id x9OFMShk000763;
 Thu, 24 Oct 2019 17:22:28 +0200
Received: from [192.168.56.2] (static-2-140-87-188.ipcom.comunitel.net
 [188.87.140.2]) (authenticated bits=0)
 by smtp.upv.es (8.14.7/8.14.7) with ESMTP id x9OFMRgO002555
 (version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT); 
 Thu, 24 Oct 2019 17:22:27 +0200
Subject: Re: [PATCH] Fix security issue when reading username and password
To: Daniel Kiper <dkiper@net-space.pl>, Hector Marco <hecmargi@upv.es>
Cc: Javier Martinez Canillas <javierm@redhat.com>, grub-devel@gnu.org
References: <20191018123901.13945-1-javierm@redhat.com>
 <20191023101406.yrrlihinqlblkmyx@tomti.i.net-space.pl>
 <183c3cc5-cf99-ceae-49d7-a80834495221@upv.es>
 <d593ac91-b38f-b4b1-e8fe-50efbc7b2a3f@upv.es>
 <20191024150427.4tig22aqw6clbci5@tomti.i.net-space.pl>
From: iripoll <iripoll@disca.upv.es>
Message-ID: <8b81122b-784b-18fa-3762-16dad549070d@disca.upv.es>
Date: Thu, 24 Oct 2019 17:22:36 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
 Thunderbird/60.9.0
MIME-Version: 1.0
In-Reply-To: <20191024150427.4tig22aqw6clbci5@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 158.42.249.61
X-Mailman-Approved-At: Thu, 24 Oct 2019 12:14:26 -0400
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
X-List-Received-Date: Thu, 24 Oct 2019 15:22:45 -0000


Hi Daniel,

   We wrote a blog entry explaining the problem and how it can be exploited:

http://hmarco.org/bugs/CVE-2015-8370-Grub2-authentication-bypass.html

    The underflow (although it is unsigned) takes effect in the function grub_memset.
The exploitation is extremely hard to do but possible, as shown in the blog.

Regards,
Ismael.

On 24/10/19 17:04, Daniel Kiper wrote:
> Hi Hector,
> 
> On Thu, Oct 24, 2019 at 03:22:43PM +0100, Hector Marco wrote:
>> Hello Daniel,
>>
>> Something went wrong in my last email, what I wanted to say is:
>>
>> The patch prevents that "cur_len" underflows. No negative values for
>> "cur_len" so no way to underflow the "cur_len" variable and therefore no
>> vulnerability.
> 
> First of all cur_len is unsigned. So, it does not get negative values at
> all. Though even it was signed I cannot see where in the code it can get
> negative value. Am I missing something?
> 
> Daniel
> 
>> Hector.
>>
>>
>> On 24/10/2019 15:13, Hector Marco wrote:
>>> Hello Daniel,
>>>
>>> The patch prevents that "cur_len" underflows. No negative values for
>>> "cur_len" so way to underflow the "cur_len" variable and therefore
>>>
>>> I hope this helps,
>>>
>>> Hector.
>>>
>>>
>>>
>>> On 23/10/2019 11:14, Daniel Kiper wrote:
>>>> On Fri, Oct 18, 2019 at 02:39:01PM +0200, Javier Martinez Canillas wrote:
>>>>> From: Hector Marco-Gisbert <hecmargi@upv.es>
>>>>>
>>>>>    This patch fixes two integer underflows at:
>>>>>      * grub-core/lib/crypto.c
>>>>>      * grub-core/normal/auth.c
>>>>>
>>>>> Resolves: CVE-2015-8370
>>>>>
>>>>> Signed-off-by: Hector Marco-Gisbert <hecmargi@upv.es>
>>>>> Signed-off-by: Ismael Ripoll-Ripoll <iripoll@disca.upv.es>
>>>>> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
>>>>> ---
>>>>>
>>>>>   grub-core/lib/crypto.c  | 2 +-
>>>>>   grub-core/normal/auth.c | 2 +-
>>>>>   2 files changed, 2 insertions(+), 2 deletions(-)
>>>>>
>>>>> diff --git a/grub-core/lib/crypto.c b/grub-core/lib/crypto.c
>>>>> index ca334d5a40e..e6c78d16d39 100644
>>>>> --- a/grub-core/lib/crypto.c
>>>>> +++ b/grub-core/lib/crypto.c
>>>>> @@ -468,7 +468,7 @@ grub_password_get (char buf[], unsigned buf_size)
>>>>>   	  break;
>>>>>   	}
>>>>>
>>>>> -      if (key == '\b')
>>>>> +      if (key == '\b' && cur_len)
>>>>>   	{
>>>>>   	  if (cur_len)
>>>>>   	    cur_len--;
>>>>> diff --git a/grub-core/normal/auth.c b/grub-core/normal/auth.c
>>>>> index 6be678c0de1..c35ce972473 100644
>>>>> --- a/grub-core/normal/auth.c
>>>>> +++ b/grub-core/normal/auth.c
>>>>> @@ -172,7 +172,7 @@ grub_username_get (char buf[], unsigned buf_size)
>>>>>   	  break;
>>>>>   	}
>>>>>
>>>>> -      if (key == GRUB_TERM_BACKSPACE)
>>>>> +      if (key == GRUB_TERM_BACKSPACE && cur_len)
>>>>>   	{
>>>>>   	  if (cur_len)
>>>>>   	    {
>>>>
>>>> TBH, I do not understand how this patch helps. It only delays continue
>>>> execution to the next "if (!grub_isprint (key))" if cur_len == 0.
>>>>
>>>> Daniel

