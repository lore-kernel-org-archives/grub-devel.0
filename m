Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1npOzz-0007Ox-Ex
	for mharc-grub-devel@gnu.org; Fri, 13 May 2022 02:42:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44680)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1npOzr-0007O6-FA
 for grub-devel@gnu.org; Fri, 13 May 2022 02:41:58 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:59507 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1npOzn-0002U0-JY
 for grub-devel@gnu.org; Fri, 13 May 2022 02:41:55 -0400
Received: from [192.168.0.2] (ip5f5aeb24.dynamic.kabel-deutschland.de
 [95.90.235.36])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 5B1A461EA1929
 for <grub-devel@gnu.org>; Fri, 13 May 2022 08:41:20 +0200 (CEST)
Message-ID: <30ab9cf3-11c2-ec08-a4fa-f9fc3928e007@molgen.mpg.de>
Date: Fri, 13 May 2022 08:41:20 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.8.1
Subject: Re: [PATCH 2/2] docs: Add documentation for the efitextmode command
Content-Language: en-US
To: grub-devel@gnu.org
References: <cover.1652324591.git.development@efficientek.com>
 <3f2a99621316eeb84272a97b7c2bd3f16fbc56ff.1652324591.git.development@efficientek.com>
 <5ce3eb2f-951c-67c5-093d-08371851427f@molgen.mpg.de>
 <20220512174635.3ab7aa61@crass-HP-ZBook-15-G2>
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20220512174635.3ab7aa61@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 13 May 2022 06:41:59 -0000

Dear Glenn,


Am 13.05.22 um 00:46 schrieb Glenn Washburn:
> On Thu, 12 May 2022 08:08:32 +0200 Paul Menzel wrote:

[…]

>> Am 12.05.22 um 05:07 schrieb Glenn Washburn:
>>> Signed-off-by: Glenn Washburn <development@efficientek.com>
>>
>> *Add documentation for …* could be abbreviated to *Document …* in the
>> git commit message summary.
>>
>>> ---
>>>    docs/grub.texi | 23 +++++++++++++++++++++++
>>>    1 file changed, 23 insertions(+)
>>>
>>> diff --git a/docs/grub.texi b/docs/grub.texi
>>> index 3b5522b0a..50ef28edd 100644
>>> --- a/docs/grub.texi
>>> +++ b/docs/grub.texi
>>> @@ -4202,6 +4202,7 @@ you forget a command, you can run the command @command{help}
>>>   * distrust::                    Remove a pubkey from trusted keys
>>>   * drivemap::                    Map a drive to another
>>>   * echo::                        Display a line of text
>>> +* efitextmode::                 Set/Get text output mode resolution
>>>   * eval::                        Evaluate agruments as GRUB commands
>>>   * export::                      Export an environment variable
>>>   * false::                       Do nothing, unsuccessfully
>>> @@ -4638,6 +4639,28 @@ character will print that character.
>>>    @end deffn
>>>    
>>>    
>>> +@node efitextmode
>>> +@subsection efitextmode
>>> +
>>> +@deffn Command efitextmode [min | max | mode_num]
>>> +When used with no arguments displays all available text output modes. The
>>> +set mode determines the columns and rows of the text display when in
>>> +text mode. An asterisk, @samp{*}, will be at the end of the line of the
>>> +currently set mode.
>>> +
>>> +Otherwise the command only takes a single parameter, which can be
>>> +@samp{min}, @samp{max}, or a mode number given by the listing when run
>>> +with no arguments. These arguments set the mode to the minimum, maximum,
>>> +and particular mode respectively.
>>> +
>>> +By default GRUB will start in whatever mode the EFI firmware defaults to.
>>> +There are firmwares known to setup the default mode such that output
>>
>> The verb *set up* is spelled with a space.
>>
>>> +behaves strangely. Setting the mode can fix this.
>>
>> Should your device be mentioned in the documentation, and one of the
>> strangeness be described?
> 
> I deliberately was vague here because I don't think the specifics
> matter. The point I wanted to get across is that if your text mode
> EFI console is behaving strangely (define it how ever you want), that a
> mode switch may fix things. This is not to presume that other
> strangeness can't be fixed by doing a mode switch. Perhaps I could add
> after "strangely", ", for example your cursor in the grub shell never
> reaches the bottom of the screen or when typing input characters from
> previous command output are overwritten". I don't think my device need
> be mentioned.

Yes, I like your suggestion.

[…]


Kind regards,

Paul

