Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LyRWz-0004hb-DQ
	for mharc-grub-devel@gnu.org; Mon, 27 Apr 2009 10:10:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LyRWu-0004gp-Ex
	for grub-devel@gnu.org; Mon, 27 Apr 2009 10:09:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LyRWp-0004g0-BW
	for grub-devel@gnu.org; Mon, 27 Apr 2009 10:09:56 -0400
Received: from [199.232.76.173] (port=45649 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LyRWo-0004fo-F0
	for grub-devel@gnu.org; Mon, 27 Apr 2009 10:09:50 -0400
Received: from c60.cesmail.net ([216.154.195.49]:12024)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1LyRWo-0001iu-5x
	for grub-devel@gnu.org; Mon, 27 Apr 2009 10:09:50 -0400
Received: from unknown (HELO webmail1) ([192.168.1.181])
	by c60.cesmail.net with ESMTP; 27 Apr 2009 10:09:49 -0400
Received: from c-69-141-194-35.hsd1.pa.comcast.net
	(c-69-141-194-35.hsd1.pa.comcast.net [69.141.194.35]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Mon, 27 Apr 2009
	10:10:03 -0400
Message-ID: <20090427101003.182klb9t5w48wkko-cebfxv@webmail.spamcop.net>
Date: Mon, 27 Apr 2009 10:10:03 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <1240807939.4158.35.camel@ct>
	<ca0f59980904262315y7d443055tb5780ae8ede0998a@mail.gmail.com>
In-Reply-To: <ca0f59980904262315y7d443055tb5780ae8ede0998a@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Commands not executed in the else branch
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 27 Apr 2009 14:09:57 -0000

Quoting Bean <bean123ch@gmail.com>:

> Hi,
>
> It's caused by the propagation of grub_errno value. This patch should fix it.
>
> diff --git a/normal/execute.c b/normal/execute.c
> index 8bf6d17..aec4589 100644
> --- a/normal/execute.c
> +++ b/normal/execute.c
> @@ -177,6 +177,7 @@ grub_script_execute_cmdif (struct grub_script_cmd *cmd)
>       read from the env variable `?'.  */
>    grub_script_execute_cmd (cmdif->exec_to_evaluate);
>    result = grub_env_get ("?");
> +  grub_errno = 0;
>
>    /* Execute the `if' or the `else' part depending on the value of
>       `?'.  */

Thanks, it's working fine!

-- 
Regards,
Pavel Roskin


