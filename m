Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EwAxN-0005au-S8
	for mharc-grub-devel@gnu.org; Mon, 09 Jan 2006 23:18:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EwAxL-0005ZR-Lk
	for grub-devel@gnu.org; Mon, 09 Jan 2006 23:17:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EwAxI-0005Xt-Sk
	for grub-devel@gnu.org; Mon, 09 Jan 2006 23:17:58 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EwAxI-0005Xc-DK
	for grub-devel@gnu.org; Mon, 09 Jan 2006 23:17:56 -0500
Received: from [192.47.44.103] (helo=zanshin.gniibe.org)
	by monty-python.gnu.org with esmtp (TLS-1.0:RSA_AES_128_CBC_SHA:16)
	(Exim 4.34) id 1EwAzg-0002Ct-9n
	for grub-devel@gnu.org; Mon, 09 Jan 2006 23:20:24 -0500
Received: from [150.82.173.134] by zanshin.gniibe.org with esmtpsa
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <gniibe@m17n.org>) id 1EwAvC-0008EG-KD
	for grub-devel@gnu.org; Tue, 10 Jan 2006 13:15:46 +0900
Message-ID: <43C334DA.4020708@m17n.org>
Date: Tue, 10 Jan 2006 13:15:22 +0900
From: NIIBE Yutaka <gniibe@m17n.org>
Organization: Free Software Initiative of Japan
User-Agent: Debian Thunderbird 1.0.7 (X11/20051017)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <43C30406.1060906@m17n.org>
	<200601100330.AA00637@bbb-jz5c7z9hn9y.digitalinfra.co.jp>
In-Reply-To: <200601100330.AA00637@bbb-jz5c7z9hn9y.digitalinfra.co.jp>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Subject: Re: Networking status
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
X-List-Received-Date: Tue, 10 Jan 2006 04:18:00 -0000

Jun OKAJIMA wrote:
> Why you dont use kexec() but grub?

Just a comment from my point of view.

Perhaps, you live in a happy world, Linux on IA-32, or something where
all the functionalities are available *already*.

To run kexec successfully, we need working Linux beforehand.  FWIW,
we are developing or porting Linux itself.

Linux or other kernel requires many feature to porters.  Say, context
switch, semaphore, interrupt handling and others.  While my code runs
in single thread, no requirement on such things.
-- 


