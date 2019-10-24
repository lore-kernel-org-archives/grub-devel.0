Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iNg4r-0003cJ-7X
	for mharc-grub-devel@gnu.org; Thu, 24 Oct 2019 12:35:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59534)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <hecmargi@upv.es>) id 1iNg4m-0003RL-Hc
 for grub-devel@gnu.org; Thu, 24 Oct 2019 12:35:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <hecmargi@upv.es>) id 1iNg4j-0003Dc-CF
 for grub-devel@gnu.org; Thu, 24 Oct 2019 12:35:02 -0400
Received: from smtpsal1.cc.upv.es ([158.42.249.61]:52016 helo=smtpsalv.upv.es)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <hecmargi@upv.es>) id 1iNg4i-0003CQ-PL
 for grub-devel@gnu.org; Thu, 24 Oct 2019 12:35:01 -0400
Received: from smtpx.upv.es (smtpxv.cc.upv.es [158.42.249.46])
 by smtpsalv.upv.es (8.14.7/8.14.7) with ESMTP id x9OGYv1h025962
 (version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Thu, 24 Oct 2019 18:34:57 +0200
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=upv.es; s=default;
 t=1571934898; bh=aotE2Ip69eef1Lpq1DKdmiOabmF1gNRjDx2xMYlwOIA=;
 h=Subject:To:Cc:References:From:Date:In-Reply-To:From;
 b=ivb694un0qHa4jQ3ejfUaDFHoM/CkgeHlAEfUrcqh3Ss4gE9vTGGJzPx3+dGWcJw1
 vF9uxjNRDEUQ638mbkwjGG77tORdjKgaXVAlLspF23NIThJagLdzKJI8cx9vnNo86s
 KQ5A+ZiBcB6unG90NVac6HZt2KRf5vn3h1XrkXCcT51DoLKoQuJYCzSTObN8BSIUyd
 0420m6+3Car3bHRiNaG23EJmXw6BEBlTtowUn06tszBcAFW0ES7y5HkrI6UqubLKI7
 CLwSh3Qe9ZyYAc5r7SWu7ptIcYeotdHOkmLClbvWjFX6As+aLkFu89snXRrU9oXTn2
 fVz43qd/oWg5A==
Received: from smtp.upv.es (smtpv.cc.upv.es [158.42.249.16])
 by smtpx.upv.es (8.14.7/8.14.7) with ESMTP id x9OGYvkH011354;
 Thu, 24 Oct 2019 18:34:57 +0200
Received: from [192.168.1.12] (host-92-1-131-120.as43234.net [92.1.131.120])
 (authenticated bits=0)
 by smtp.upv.es (8.14.7/8.14.7) with ESMTP id x9OGYt3F024962
 (version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT); 
 Thu, 24 Oct 2019 18:34:56 +0200
Subject: Re: [PATCH] Fix security issue when reading username and password
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Javier Martinez Canillas <javierm@redhat.com>, grub-devel@gnu.org,
 Ismael Ripoll-Ripoll <iripoll@disca.upv.es>
References: <20191018123901.13945-1-javierm@redhat.com>
 <20191023101406.yrrlihinqlblkmyx@tomti.i.net-space.pl>
 <183c3cc5-cf99-ceae-49d7-a80834495221@upv.es>
 <d593ac91-b38f-b4b1-e8fe-50efbc7b2a3f@upv.es>
 <20191024150427.4tig22aqw6clbci5@tomti.i.net-space.pl>
From: Hector Marco <hecmargi@upv.es>
Openpgp: preference=signencrypt
Message-ID: <0319ffb2-7c11-d0da-a4cf-50a786e9e47d@upv.es>
Date: Thu, 24 Oct 2019 17:34:54 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
 Thunderbird/60.9.0
MIME-Version: 1.0
In-Reply-To: <20191024150427.4tig22aqw6clbci5@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 158.42.249.61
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
X-List-Received-Date: Thu, 24 Oct 2019 16:35:07 -0000

Hi Daniel,

Sorry I didn't pay to much attention to this. Yes, it is unsigned but
the underflow is still there.

Maybe what you are missing is that this underflowed value (cur_len) is
later used in grub_memset( buf + cur_len, 0, buf_size - cur_len); which
results in a buffer overflow (not underflow this time).

As Ismael say, please read the entry we wrote in 2015
http://hmarco.org/bugs/CVE-2015-8370-Grub2-authentication-bypass.html


Best regards,
Hector.


On 24/10/2019 16:04, Daniel Kiper wrote:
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
>>>>>   This patch fixes two integer underflows at:
>>>>>     * grub-core/lib/crypto.c
>>>>>     * grub-core/normal/auth.c
>>>>>
>>>>> Resolves: CVE-2015-8370
>>>>>
>>>>> Signed-off-by: Hector Marco-Gisbert <hecmargi@upv.es>
>>>>> Signed-off-by: Ismael Ripoll-Ripoll <iripoll@disca.upv.es>
>>>>> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
>>>>> ---
>>>>>
>>>>>  grub-core/lib/crypto.c  | 2 +-
>>>>>  grub-core/normal/auth.c | 2 +-
>>>>>  2 files changed, 2 insertions(+), 2 deletions(-)
>>>>>
>>>>> diff --git a/grub-core/lib/crypto.c b/grub-core/lib/crypto.c
>>>>> index ca334d5a40e..e6c78d16d39 100644
>>>>> --- a/grub-core/lib/crypto.c
>>>>> +++ b/grub-core/lib/crypto.c
>>>>> @@ -468,7 +468,7 @@ grub_password_get (char buf[], unsigned buf_size)
>>>>>  	  break;
>>>>>  	}
>>>>>
>>>>> -      if (key == '\b')
>>>>> +      if (key == '\b' && cur_len)
>>>>>  	{
>>>>>  	  if (cur_len)
>>>>>  	    cur_len--;
>>>>> diff --git a/grub-core/normal/auth.c b/grub-core/normal/auth.c
>>>>> index 6be678c0de1..c35ce972473 100644
>>>>> --- a/grub-core/normal/auth.c
>>>>> +++ b/grub-core/normal/auth.c
>>>>> @@ -172,7 +172,7 @@ grub_username_get (char buf[], unsigned buf_size)
>>>>>  	  break;
>>>>>  	}
>>>>>
>>>>> -      if (key == GRUB_TERM_BACKSPACE)
>>>>> +      if (key == GRUB_TERM_BACKSPACE && cur_len)
>>>>>  	{
>>>>>  	  if (cur_len)
>>>>>  	    {
>>>>
>>>> TBH, I do not understand how this patch helps. It only delays continue
>>>> execution to the next "if (!grub_isprint (key))" if cur_len == 0.
>>>>
>>>> Daniel


