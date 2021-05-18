Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lizvx-0007qW-6N
	for mharc-grub-devel@gnu.org; Tue, 18 May 2021 09:38:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37626)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <egori@basealt.ru>) id 1liuUE-0003OM-3E
 for grub-devel@gnu.org; Tue, 18 May 2021 03:49:54 -0400
Received: from air.basealt.ru ([194.107.17.39]:51180)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <egori@basealt.ru>) id 1liuUC-0006T6-6N
 for grub-devel@gnu.org; Tue, 18 May 2021 03:49:53 -0400
Received: by air.basealt.ru (Postfix, from userid 490)
 id 5D6FF58951E; Tue, 18 May 2021 07:49:47 +0000 (UTC)
Received: from [10.88.144.159] (obninsk.basealt.ru [217.15.195.17])
 by air.basealt.ru (Postfix) with ESMTPSA id A148E58951C;
 Tue, 18 May 2021 07:49:45 +0000 (UTC)
Subject: Re: [PATCH v2] Fix backspace in the username login prompt
To: Daniel Kiper <dkiper@net-space.pl>
References: <20210507151010.7fzbexpdg4y7og73@tomti.i.net-space.pl>
 <20210511065239.163350-1-egori@altlinux.org>
 <20210517163455.emaaayainypah2r4@tomti.i.net-space.pl>
Cc: grub-devel@gnu.org
From: Egor Ignatov <egori@basealt.ru>
Message-ID: <b6b78aa1-e302-9cd1-8864-a5ba2e0bc808@basealt.ru>
Date: Tue, 18 May 2021 10:49:45 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.10.1
MIME-Version: 1.0
In-Reply-To: <20210517163455.emaaayainypah2r4@tomti.i.net-space.pl>
Content-Type: multipart/alternative;
 boundary="------------29C007B7C91A8C0AD74636AB"
Content-Language: en-US
Received-SPF: pass client-ip=194.107.17.39; envelope-from=egori@basealt.ru;
 helo=air.basealt.ru
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, HTML_MESSAGE=0.001,
 NICE_REPLY_A=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 18 May 2021 09:38:49 -0400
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
X-List-Received-Date: Tue, 18 May 2021 07:49:54 -0000

This is a multi-part message in MIME format.
--------------29C007B7C91A8C0AD74636AB
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit

On 5/17/21 7:34 PM, Daniel Kiper wrote:
> Did you test your patch outside of username login prompt, e.g. CLI or
> menu entry editing? I am afraid your patch breaks at least these cases.
>
> Daniel

Indeed I tested it with both CLI and menu entry editing and it works fine.

Thank you for taking the time to answer me.

Egor

--------------29C007B7C91A8C0AD74636AB
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: 7bit

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <div class="moz-forward-container">
      <div class="moz-cite-prefix">On 5/17/21 7:34 PM, Daniel Kiper
        wrote:<br>
      </div>
      <blockquote type="cite"
        cite="mid:20210517163455.emaaayainypah2r4@tomti.i.net-space.pl">
        <pre class="moz-quote-pre" wrap="">Did you test your patch outside of username login prompt, e.g. CLI or
menu entry editing? I am afraid your patch breaks at least these cases.

Daniel
</pre>
      </blockquote>
      <br>
      <div class="J0lOec"><span class="VIiyi" lang="en"><span
            class="JLqJ4b ChMk0b" data-language-for-alternatives="en"
            data-language-to-translate-into="ru" data-phrase-index="0"><span>Indeed
              I tested it with both CLI and menu entry editing and it
              works fine.<br>
            </span></span></span></div>
      <div class="J0lOec"><span class="VIiyi" lang="en"><span
            class="JLqJ4b ChMk0b" data-language-for-alternatives="en"
            data-language-to-translate-into="ru" data-phrase-index="0"><span><br>
            </span></span></span></div>
      <div class="J0lOec"><span class="VIiyi" lang="en"><span
            class="JLqJ4b ChMk0b" data-language-for-alternatives="en"
            data-language-to-translate-into="ru" data-phrase-index="0"><span>Thank
              you for taking the time to answer me.</span></span></span>
        <span class="zEswK"><br>
        </span></div>
      <div class="J0lOec"><br>
      </div>
      <div class="J0lOec">Egor</div>
    </div>
  </body>
</html>

--------------29C007B7C91A8C0AD74636AB--

