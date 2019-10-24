Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iNdwe-00040b-8d
	for mharc-grub-devel@gnu.org; Thu, 24 Oct 2019 10:18:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36544)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <hecmargi@upv.es>) id 1iNdsN-0002g3-DK
 for grub-devel@gnu.org; Thu, 24 Oct 2019 10:14:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <hecmargi@upv.es>) id 1iNdsI-00034u-6q
 for grub-devel@gnu.org; Thu, 24 Oct 2019 10:14:03 -0400
Received: from smtpsal1.cc.upv.es ([158.42.249.61]:44362 helo=smtpsalv.upv.es)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <hecmargi@upv.es>) id 1iNdsD-00030u-CF
 for grub-devel@gnu.org; Thu, 24 Oct 2019 10:13:59 -0400
Received: from smtpx.upv.es (smtpxv.cc.upv.es [158.42.249.46])
 by smtpsalv.upv.es (8.14.7/8.14.7) with ESMTP id x9OEDl4a011143
 (version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Thu, 24 Oct 2019 16:13:47 +0200
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=upv.es; s=default;
 t=1571926427; bh=6qo6sev/L3ZM9QKxMqfKMtj3UT358meh2ZuL010pGTY=;
 h=Subject:To:Cc:References:From:Date:In-Reply-To:From;
 b=Ng7xQbCHMXHsj32KjEmhLYjuKYVfSIfawFrkrGkCIL9I4of2oqNP2bRkcc+gQBG95
 KSiTqC4G0XhVRGniJDqTn7Nm62TCoCRvPcMy4R6PhY/dsBa1p5dIvhUAnlMP9kqg75
 pMuGFb2W1+uCpn2lbxsWW9ZwVVVCHkB5epCaOrgR8rUyK8h0oxwZLQ2zSeSYTjHJtV
 +D+i2B2aslxPqcVcgT0uPkgABztuWglBo4WR7pRDFojXmOJQLSXc5GI723qXlbuIO+
 7oC9bj1GX0XLhdQct6e/RwRs23xXQMGNi/uaZxutzPtSDFBO4fS3E0MIdpv/e1h2y4
 4HwU9GPYkMpkQ==
Received: from smtp.upv.es (smtpv.cc.upv.es [158.42.249.16])
 by smtpx.upv.es (8.14.7/8.14.7) with ESMTP id x9OEDlMY023023;
 Thu, 24 Oct 2019 16:13:47 +0200
Received: from [10.16.13.226] ([146.191.95.1]) (authenticated bits=0)
 by smtp.upv.es (8.14.7/8.14.7) with ESMTP id x9OEDikN019354
 (version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT); 
 Thu, 24 Oct 2019 16:13:46 +0200
Subject: Re: [PATCH] Fix security issue when reading username and password
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Javier Martinez Canillas <javierm@redhat.com>, grub-devel@gnu.org,
 Ismael Ripoll-Ripoll <iripoll@disca.upv.es>
References: <20191018123901.13945-1-javierm@redhat.com>
 <20191023101406.yrrlihinqlblkmyx@tomti.i.net-space.pl>
From: Hector Marco <hecmargi@upv.es>
Openpgp: preference=signencrypt
Message-ID: <183c3cc5-cf99-ceae-49d7-a80834495221@upv.es>
Date: Thu, 24 Oct 2019 15:13:44 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
 Thunderbird/60.9.0
MIME-Version: 1.0
In-Reply-To: <20191023101406.yrrlihinqlblkmyx@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 158.42.249.61
X-Mailman-Approved-At: Thu, 24 Oct 2019 10:18:31 -0400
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
X-List-Received-Date: Thu, 24 Oct 2019 14:14:10 -0000

Hello Daniel,

The patch prevents that "cur_len" underflows. No negative values for
"cur_len" so way to underflow the "cur_len" variable and therefore

I hope this helps,

Hector.



On 23/10/2019 11:14, Daniel Kiper wrote:
> On Fri, Oct 18, 2019 at 02:39:01PM +0200, Javier Martinez Canillas wrote:
>> From: Hector Marco-Gisbert <hecmargi@upv.es>
>>
>>   This patch fixes two integer underflows at:
>>     * grub-core/lib/crypto.c
>>     * grub-core/normal/auth.c
>>
>> Resolves: CVE-2015-8370
>>
>> Signed-off-by: Hector Marco-Gisbert <hecmargi@upv.es>
>> Signed-off-by: Ismael Ripoll-Ripoll <iripoll@disca.upv.es>
>> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
>> ---
>>
>>  grub-core/lib/crypto.c  | 2 +-
>>  grub-core/normal/auth.c | 2 +-
>>  2 files changed, 2 insertions(+), 2 deletions(-)
>>
>> diff --git a/grub-core/lib/crypto.c b/grub-core/lib/crypto.c
>> index ca334d5a40e..e6c78d16d39 100644
>> --- a/grub-core/lib/crypto.c
>> +++ b/grub-core/lib/crypto.c
>> @@ -468,7 +468,7 @@ grub_password_get (char buf[], unsigned buf_size)
>>  	  break;
>>  	}
>>
>> -      if (key == '\b')
>> +      if (key == '\b' && cur_len)
>>  	{
>>  	  if (cur_len)
>>  	    cur_len--;
>> diff --git a/grub-core/normal/auth.c b/grub-core/normal/auth.c
>> index 6be678c0de1..c35ce972473 100644
>> --- a/grub-core/normal/auth.c
>> +++ b/grub-core/normal/auth.c
>> @@ -172,7 +172,7 @@ grub_username_get (char buf[], unsigned buf_size)
>>  	  break;
>>  	}
>>
>> -      if (key == GRUB_TERM_BACKSPACE)
>> +      if (key == GRUB_TERM_BACKSPACE && cur_len)
>>  	{
>>  	  if (cur_len)
>>  	    {
> 
> TBH, I do not understand how this patch helps. It only delays continue
> execution to the next "if (!grub_isprint (key))" if cur_len == 0.
> 
> Daniel
> 


