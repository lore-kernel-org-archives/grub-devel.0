Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hQXJo-0003QP-9j
	for mharc-grub-devel@gnu.org; Tue, 14 May 2019 09:18:08 -0400
Received: from eggs.gnu.org ([209.51.188.92]:49303)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hQXJl-0003QF-TO
	for grub-devel@gnu.org; Tue, 14 May 2019 09:18:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hQXJk-0007k7-Ao
	for grub-devel@gnu.org; Tue, 14 May 2019 09:18:05 -0400
Received: from mail.csgraf.de ([188.138.100.120]:33810
	helo=zulu616.server4you.de) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hQXJk-0007fb-2h
	for grub-devel@gnu.org; Tue, 14 May 2019 09:18:04 -0400
Received: from macbook-2.local (unknown [70.102.71.89])
	by csgraf.de (Postfix) with ESMTPSA id F11BD390034F;
	Tue, 14 May 2019 15:17:59 +0200 (CEST)
Subject: Re: [PATCH v2 1/8] travis: Run bootstrap instead of autogen.sh
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <dkiper@net-space.pl>
References: <20190502065537.25636-1-agraf@csgraf.de>
	<20190502065537.25636-2-agraf@csgraf.de>
	<20190510110316.dkmrs6q7lrscwdca@tomti.i.net-space.pl>
From: Alexander Graf <agraf@csgraf.de>
Message-ID: <21be9661-94b5-ce31-bf15-b14642a89995@csgraf.de>
Date: Tue, 14 May 2019 06:17:58 -0700
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.14; rv:60.0)
	Gecko/20100101 Thunderbird/60.6.1
MIME-Version: 1.0
In-Reply-To: <20190510110316.dkmrs6q7lrscwdca@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
Content-Language: en-US
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 188.138.100.120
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
X-List-Received-Date: Tue, 14 May 2019 13:18:07 -0000


On 10.05.19 13:03, Daniel Kiper wrote:
> On Thu, May 02, 2019 at 08:55:30AM +0200, Alexander Graf wrote:
>> Commit 35b909062e7b3 ("gnulib: Upgrade Gnulib and switch to bootstrap tool")
>> changed the build flow from running ./autogen.sh to running ./bootstrap
>> but missed to update .travis.yml. Adapt it accordingly.
>>
>> Fixes: 35b909062e7b3 ("gnulib: Upgrade Gnulib and switch to bootstrap tool")
>> Signed-off-by: Alexander Graf <agraf@csgraf.de>
>>
>> ---
>>
>> v1 -> v2:
>>
>>   - use local gnulib copy (saves ~3m git checkout time)
>> ---
>>  .travis.yml | 7 ++++++-
>>  1 file changed, 6 insertions(+), 1 deletion(-)
>>
>> diff --git a/.travis.yml b/.travis.yml
>> index 81de20fa3..6b8f97830 100644
>> --- a/.travis.yml
>> +++ b/.travis.yml
>> @@ -18,6 +18,7 @@ addons:
>>      - python
>>      - qemu-system
>>      - unifont
>> +    - gnulib
>>
>>  env:
>>    global:
>> @@ -35,7 +36,11 @@ before_script:
>>  script:
>>    # Comments must be outside the command strings below, or the Travis parser
>>    # will get confused.
>> -  - ./autogen.sh
>> +
>> +  # The Ubuntu gnulib does not compile with gcc8, so only use it with the system compiler
>> +  - if [ ! "$CROSS_TARGETS" ]; then rm -rf gnulib; ln -s /usr/share/gnulib; fi
> I would not depend on it at all. Could you drop this and gnulib package
> addition above?


The gnulib package dependency gets us all the other dependencies that
gnulib pulls in - and is much more obvious than listing them explicitly.

The hack here shaves down compilation time by a few minutes for x86
targets - and latency is definitely important. I'd really prefer to
leave it in.


Alex



