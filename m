Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lUaII-0004Mv-O6
	for mharc-grub-devel@gnu.org; Thu, 08 Apr 2021 15:26:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36730)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <didier@slint.fr>) id 1lUaIC-0004ML-Ps
 for grub-devel@gnu.org; Thu, 08 Apr 2021 15:26:18 -0400
Received: from darkstar.slint.fr ([172.105.89.79]:54132)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <didier@slint.fr>) id 1lUaIA-0006hL-Eb
 for grub-devel@gnu.org; Thu, 08 Apr 2021 15:26:15 -0400
Received: from ici.slint.fr (sfa89-1-78-208-157-71.fbx.proxad.net
 [78.208.157.71])
 by darkstar.slint.fr (Postfix) with ESMTPSA id E3F10A3E90
 for <grub-devel@gnu.org>; Thu,  8 Apr 2021 20:26:05 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=slint.fr; s=default;
 t=1617906366; bh=eKH0yBbV5IKPgfJXn5odiWkym2sSWfrlxOvDIikO+10=;
 h=Subject:To:References:From:Date:In-Reply-To:From;
 b=ty9nPUzPy0mBNfUMJglr2D0rnfdNU9z8pDlJ4HVYS2BaNqPqeZ+3mvBtfMOdhG1c1
 tMInjfK52jd3tKQMF3p4zklodI63KpHV88XYARNYLWJZQy3PsdUzzrLpP8pQi8g5bb
 2zTs5JQ/UtmNMrvQP7DZeMt3zKW0EUXDXdnHZrg8kAo70x9+p5Io3hW/OQOHkckkmz
 ba0JHQ/5yoNXPEurGhV82wlGpE8K9HAWRtLIsFutbtyocfyf2fQ8PPfA7vUbe7TOFJ
 Lap8VSFiertymQMuGCXkVuQjEd/iPia0Xtng9Y+JdXGT7UQry0myONmXBhicE2qKGN
 +Dd1USTNpJO1Q==
Subject: Re: GRUB 2.06
To: grub-devel@gnu.org
References: <cover.1617235760.git.development@efficientek.com>
 <20210408165349.otipx6gohm64bsud@tomti.i.net-space.pl>
 <aaa36793-cf9b-2539-f614-f9e24232eb8f@slint.fr>
From: Didier Spaier <didier@slint.fr>
Message-ID: <ab89f445-2c34-436b-11a5-943f07046de1@slint.fr>
Date: Thu, 8 Apr 2021 23:26:08 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.12.0
MIME-Version: 1.0
In-Reply-To: <aaa36793-cf9b-2539-f614-f9e24232eb8f@slint.fr>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.105.89.79; envelope-from=didier@slint.fr;
 helo=darkstar.slint.fr
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, NICE_REPLY_A=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Thu, 08 Apr 2021 19:26:18 -0000


Le 08/04/2021 à 21:28, Didier Spaier a écrit :
> I am fine with shipping GRUB up to some commit in Slint, but not all
> distributions accept to do that, or to carry a zillion patches as does 
> Debian.
> 
> As result, end users complain "GRUB is broken" whereas a patch that fix the
> issue of which they suffer of has been committed upstream a long time ago.
> 
> An example that comes to mind is:
> 6643507ce30f775008e093580f0c9499dfb2c485
> 
> Folks running Slackware-current also suffer of it:
> https://https://www.linuxquestions.org/questions/slackware-14/requests-for-current-14-2-15-0-a-4175620463/#post6236544www.linuxquestions.org/questions/slackware-14/requests-for-current-14-2-15-0-a-4175620463/#post6236544 

Sorry, wrong link, read:
https://www.linuxquestions.org/questions/slackware-14/requests-for-current-14-2-15-0-a-4175620463/#post6236544www.linuxquestions.org/questions/slackware-14/requests-for-current-14-2-15-0-a-4175620463/#post6236544 


And sorry to have appended by mistake a quote from another thread.

Didier

