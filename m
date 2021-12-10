Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mvpJO-000893-4a
	for mharc-grub-devel@gnu.org; Fri, 10 Dec 2021 18:28:22 -0500
Received: from eggs.gnu.org ([209.51.188.92]:39364)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <schierlm@gmx.de>) id 1mvpJN-00088s-GR
 for grub-devel@gnu.org; Fri, 10 Dec 2021 18:28:21 -0500
Received: from mout.gmx.net ([212.227.17.22]:50263)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <schierlm@gmx.de>) id 1mvpJL-0007Rr-4x
 for grub-devel@gnu.org; Fri, 10 Dec 2021 18:28:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1639178894;
 bh=g0BJchuWjO9mrc7D+ux4i5FIyZhic2KjUUlwJxlTXZg=;
 h=X-UI-Sender-Class:Date:Subject:To:References:From:In-Reply-To;
 b=XZghIWzbk33XBQnHKfAq6swNhtlSYNQv6hVEDxd3Kz48DXBRPKyzUbOf4zNAi/aOS
 JMmaqaBf8knZqhU7ImmZPg4mS1yTMZAX4WtZlMrk9ERY3whr767pwguj4639fY9OhX
 K0wJ88B5uraCAp6YT0Y6XQW5ogH2XkaqXogynMFg=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.178.23] ([79.195.95.75]) by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1My32F-1mc7pi36it-00zYst; Sat, 11
 Dec 2021 00:28:13 +0100
Message-ID: <bc70188b-17ea-1a79-8ecb-e8f2b95d6f7a@gmx.de>
Date: Sat, 11 Dec 2021 00:28:12 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:91.0) Gecko/20100101
 Thunderbird/91.4.0
Subject: Re: [PATCH v3] misc: Allow selective disabling of debug facility names
Content-Language: de-DE
To: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
References: <20211210081352.1128144-1-development@efficientek.com>
From: Michael Schierl <schierlm@gmx.de>
In-Reply-To: <20211210081352.1128144-1-development@efficientek.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:YSyFUusPwimCbdU3tXyjhjbX1bizRV3UwAj8oeuQ+UHu0iopff2
 NAHUV0NixRBv+lnYW+HaOFrsEAnwSyZyuB4t20l2fTXrzsmYdGDlE+WvxcS64idZnXlqxJQ
 pb7NK4JEuFWv5WORCTE1oMEX2kHHZbcqCzdW+PHTSqi6mW9ktAy4NhDHgCFlAdqZXuI2XFH
 PKdGwg3RQj8WVISXyCQVA==
X-UI-Out-Filterresults: notjunk:1;V03:K0:DJ/thnInwq8=:x3WEmdk6HmOcaQfibvKq5z
 1JAJL62zEA8CIZL2YAHCTII2hKvdExvKl1JAIxfDonhsaXUZOF62osjNpvWFX4B9wyEMr13EX
 csKBM7ybDpfcspAQ5omGbbHkBlHb0Qdi8Dm7ACf/RH/YujRZKPDnZXe8YpHT8LrJAZpZksN7R
 X/bgL+oNj0C6HNg3KFxXz37z2BbEijq8XOjQpJdofHvTl5JxGmMYlLCo7rHcv1VqNWlR8GktG
 TZRudjT70WvjlZhCKspY7WvT+T/ptY4UqlokpRtURMbPQT0qUwo06e1rhOMNQdc/5BdtOxoL6
 8oAnfDTXiDaOgxCmhL1ipyl+iQFcNjgMIEhdQF2ParqlgE5F3v6bbZC++fxsT9bWQ5+aPyCcS
 ktvnC63YzVJ6xDZlZq6do/cUaUt903Ij3xD+36Jush707D1UaNVwpy9g06P4mg69rfZo5S1wh
 AVISGsFg8im6F9T37YCOlz4JClmmuFhMZ0oXYAPp7foOMBtkZMlFuEXvcAvnAt4YHzjyAcoBs
 GZhrd9WIfdhXUXIFr/0ysed0NO3NqDJrQu7YXGsoWQXIYTrA9MtXmQpGSnX4EDpLF+E/siq0x
 Swdus4ycEdfL4FPwE3QgNA8QEQNWiHPPEESXXPV5ASl88oYSHf9JKoBoWhzCrduoqIpMDMuqi
 qHUnO9mZNSHiurc8adKQTHAYmOy3EaYj4gDXsfzZRewzhFzIQYkL3+tbPlQYREmdnZh2sPr38
 2V7Kxqdp6wgFWKsBF7jw507H0FtHBd4tWV2OgSTKzgHmroWJlFB8PrdIou74hY3tumvssLWXP
 MlMwNsS8I4C6uGKKf4ADqQYHpm2JLPRKwPMZvJCp7Nq9nDzc3avlacoHjoubxFLPu86UEnVPi
 qWi+8uwcTYvTTgt9eofrAsE+b+/rLLTX02yi1fDhtG2JzCKkdbf8wnhnbdUkdt3iu1c4ElfSI
 wbmjP+nsBqZOjU6hNoMg0aJN9IRxbOwB4DgblDp2TrjkTd0dVaa9uOMClcijiSB1IVhnvDlzF
 akddJ8LdDxkihm8Zb3fzN62aMCskEOL2nq+cY1I1rk27M1EUoEl71GFxPRBaFZzxFq0RvGWWB
 Y5jKdzP7hrJULE=
Received-SPF: pass client-ip=212.227.17.22; envelope-from=schierlm@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, NICE_REPLY_A=-0.317,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 10 Dec 2021 23:28:21 -0000


Hello Glenn,


Am 10.12.2021 um 09:13 schrieb Glenn Washburn:
> Sometimes you know only know which debug logging facility names you want=
 to
> turn off, not necessarily all the ones you want enabled. This patch allo=
ws
> the debug string to contain facility names in the $debug variable which =
are
> prefixed with a "-" to disable debug log messages for that conditional. =
Say
> you want all debug logging on except for btrfs and scripting, then do:
>   "set debug=3Dall,-btrfs,-scripting"
>
> Note, that only the last occurence of the facility name with or without =
a
> leading "-" is considered. So simply appending ",-facilityname" to the
> $debug variable will disable that conditional. To illustrate, the comman=
d
> "set debug=3Dall,-btrfs,-scripting,btrfs" will enable btrfs.
>
> Also, add documentation explaining this new behavior.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>


LGTM.


Regards,

Michael

