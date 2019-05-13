Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hQI03-0004GN-To
	for mharc-grub-devel@gnu.org; Mon, 13 May 2019 16:56:43 -0400
Received: from eggs.gnu.org ([209.51.188.92]:45797)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <didier@slint.fr>) id 1hQI01-0004Ao-BH
	for grub-devel@gnu.org; Mon, 13 May 2019 16:56:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <didier@slint.fr>) id 1hQHxT-0003D2-SN
	for grub-devel@gnu.org; Mon, 13 May 2019 16:54:04 -0400
Received: from mta03.o2scoral.fr ([109.234.163.43]:45147)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <didier@slint.fr>) id 1hQHxT-0002ru-AH
	for grub-devel@gnu.org; Mon, 13 May 2019 16:54:03 -0400
X-MailPropre-MailScanner-From: didier@slint.fr
X-MailPropre-MailScanner-SpamCheck: not spam, SpamAssassin (cached,
	score=0.2, required 5, autolearn=disabled, DKIM_INVALID 0.10,
	DKIM_SIGNED 0.10)
X-MailPropre-MailScanner: Not scanned: please contact your Internet E-Mail
	Service Provider for details
X-MailPropre-MailScanner-ID: 189E01007C1.A4252
X-MailPropre-MailScanner-Information: Please contact the ISP for more
	information
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=slint.fr;
	s=default;
	h=Content-Transfer-Encoding:Content-Type:In-Reply-To:MIME-Version
	:Date:Message-ID:From:References:To:Subject:Sender:Reply-To:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=rtPSSJOWJtDOuHojx+8diNPkXOl5JRwbGrfT4tfD+3o=;
	b=NRoQlR6PDyF2vQYxMUeiOXoqvU
	quYoiWLcFlRcA1i5Ec2PuRURELxZ6jDNzmj/GHtoHhjaJVc8jAkHC2UTJbGF+oP/S3KKdpqDh7jMV
	YgiB/ambJh7QLvzvRfSTGD268qw8D14INlzKcPEQ5d2TvRRZhEwfVw7tcxDQZYIjwnN4=; 
Subject: Re: [PATCH v5] probe: Support probing for GPT partition UUID with -g
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Jacob Kroon <jacob.kroon@gmail.com>
References: <20190513133222.2373-1-jacob.kroon@gmail.com>
	<CAEaD8JOnMmhq4qR979iwu2Pr1AvBACSDZuZ5Dhe_5=o3KPgEVw@mail.gmail.com>
	<CAPbeDCmdi0x4QQtz5nj4kTU5=6oKGDAbUbXTZb9QtkysKCsReg@mail.gmail.com>
From: Didier Spaier <didier@slint.fr>
Openpgp: preference=signencrypt
Message-ID: <62a5e303-8b83-4b67-0b76-b7372970cf36@slint.fr>
Date: Mon, 13 May 2019 22:53:19 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.6.1
MIME-Version: 1.0
In-Reply-To: <CAPbeDCmdi0x4QQtz5nj4kTU5=6oKGDAbUbXTZb9QtkysKCsReg@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - fox.o2switch.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - slint.fr
X-Get-Message-Sender-Via: fox.o2switch.net: authenticated_id: didier@slint.fr
X-Authenticated-Sender: fox.o2switch.net: didier@slint.fr
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 109.234.163.43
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
X-List-Received-Date: Mon, 13 May 2019 20:56:42 -0000

Hello,

On 13/05/2019 22:35, Jacob Kroon wrote:
> Hi Vladimir,
> 
> On Mon, May 13, 2019 at 10:11 PM Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
>>
>> Ideally the option shouldn't be specific to GPT as other partmaps also have stable IDs. I think it's better not to have short option at all
>>
> 
> Ok, I have some questions below.
> 
>> On Mon, 13 May 2019, 20:33 Jacob Kroon, <jacob.kroon@gmail.com> wrote:
>>>
>>> Linux supports root=PARTUUID=<partuuid> boot argument, so add
>>> support for probing it. Compared to the fs UUID, the partition
>>> UUID does not change when reformatting a partition.
>>>
>>> Signed-off-by: Jacob Kroon <jacob.kroon@gmail.com>
>>> ---
>>>  docs/grub.texi             |  2 +-
>>>  grub-core/commands/probe.c | 34 ++++++++++++++++++++++++++++++++++
>>>  2 files changed, 35 insertions(+), 1 deletion(-)
>>>
>>> Changes since v4:
>>>  * Do endianess byte-swapping on the fly when formatting string
>>>
>>> diff --git a/docs/grub.texi b/docs/grub.texi
>>> index 308b25074..d85818744 100644
>>> --- a/docs/grub.texi
>>> +++ b/docs/grub.texi
>>> @@ -4771,7 +4771,7 @@ a rest.
>>>  @node probe
>>>  @subsection probe
>>>
>>> -@deffn Command probe [@option{--set} var] @option{--driver}|@option{--partmap}|@option{--fs}|@option{--fs-uuid}|@option{--label} device
>>> +@deffn Command probe [@option{--set} var] @option{--driver}|@option{--partmap}|@option{--fs}|@option{--fs-uuid}|@option{--label}|@option{--part-uuid} device
>>>  Retrieve device information. If option @option{--set} is given, assign result
>>>  to variable @var{var}, otherwise print information on the screen.
>>>  @end deffn
>>> diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
>>> index 95d272287..b26cbe2cc 100644
>>> --- a/grub-core/commands/probe.c
>>> +++ b/grub-core/commands/probe.c
>>> @@ -24,6 +24,7 @@
>>>  #include <grub/device.h>
>>>  #include <grub/disk.h>
>>>  #include <grub/partition.h>
>>> +#include <grub/gpt_partition.h>
>>>  #include <grub/net.h>
>>>  #include <grub/fs.h>
>>>  #include <grub/file.h>
>>> @@ -45,6 +46,7 @@ static const struct grub_arg_option options[] =
>>>      {"fs",             'f', 0, N_("Determine filesystem type."), 0, 0},
>>>      {"fs-uuid",                'u', 0, N_("Determine filesystem UUID."), 0, 0},
>>>      {"label",          'l', 0, N_("Determine filesystem label."), 0, 0},
>>> +    {"part-uuid",      'g', 0, N_("Determine GPT partition UUID."), 0, 0},
> 
> Is "part-uuid" ok ? I guess I should remove "GPT" from the help text ?

If I may interfere, lsblk names it PARTUUID (actually the case doesn't matter)
so I'd suggest partuuidn withjout a hyphen.

And yes, this field exists also with a 'dos' partition label (or 'msdos"
as parted calls it), not only a 'gpt'.

I can't say for other partition labels than those two, having only
used these.    

 
> I've seen both 0 and -1 being passed as short option, do they both
> mean "no short option", or is there a preference which to use in this
> case ?
> 
> /Jacob

Best,

Didier

