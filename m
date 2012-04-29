Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SOYiq-0005km-BU
	for mharc-grub-devel@gnu.org; Sun, 29 Apr 2012 14:19:48 -0400
Received: from eggs.gnu.org ([208.118.235.92]:34014)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOYio-0005kd-5L
	for grub-devel@gnu.org; Sun, 29 Apr 2012 14:19:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOYim-0005Kh-CW
	for grub-devel@gnu.org; Sun, 29 Apr 2012 14:19:45 -0400
Received: from mail-qc0-f169.google.com ([209.85.216.169]:60111)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOYim-0005K6-5r
	for grub-devel@gnu.org; Sun, 29 Apr 2012 14:19:44 -0400
Received: by qcsd16 with SMTP id d16so1299046qcs.0
	for <grub-devel@gnu.org>; Sun, 29 Apr 2012 11:19:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=3V8EmYPTYDwdjC7HTCsoOJnxmg4suj33lhR4TpiNJSc=;
	b=cpkg62v2rSkR6+FZ6F8wTgba2KNbejyLF6X+DsRoQI6XzR3vXETad06EKov/50AXFG
	sr+1Hk6J7cdAu/xTa8lXzlWDpaU0cetfokNWplkx9VkPmpqN+9r/J1tgHKhRym65jox5
	pASZzrHyjA60EK7UaRogZWPNF41+2VuTiIGstqsCxBQfE82FFdjDLNWHNoJKQI57jkP8
	YVsLOSmdcxl0gZeWb+6eJLF8TbYiqhzOaKZCEBaPRINV/JOe3hOYx+jeBTgo85OI0fTw
	J1EwIfGpQ7n/fJzt47WTqeFe2QI+kfAaX9TQOZ7ohgZ9+AlI25rbcJh3EPsuN28Efx8Q
	BrdQ==
MIME-Version: 1.0
Received: by 10.224.182.78 with SMTP id cb14mr15450564qab.56.1335723582474;
	Sun, 29 Apr 2012 11:19:42 -0700 (PDT)
Received: by 10.229.35.9 with HTTP; Sun, 29 Apr 2012 11:19:42 -0700 (PDT)
In-Reply-To: <4F9D6F43.1010607@gmail.com>
References: <CAF-6-Q1+yRzFZOXjqG3bUPAzL-W0PQ5BKYusmemf7Twbw48sMg@mail.gmail.com>
	<4F9D6F43.1010607@gmail.com>
Date: Mon, 30 Apr 2012 02:19:42 +0800
Message-ID: <CAF-6-Q2aMMTSfPnxyy43vr4bfF-0zrA-godUTkDa-Ef1kTCHqw@mail.gmail.com>
Subject: Re: [PATCH] bug fix for efi network
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 29 Apr 2012 18:19:47 -0000

2012/4/30 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 29.04.2012 10:22, Bean wrote:
>> Hi,
>>
>> This patch fix a few bugs in efinet.
>>
>> It also change the tftp block size from 1024 to 8192, which would
>> result in HUGE speed difference. In my previous testing, the larger
>> the block size, the faster the speed. It can reach up to 60-70MB/s in
>> 1Gb ethernet when block size is about 60K, therefore it would be a
>> good idea to allow user to configure this parameter. The native tftp
>> service in UEFI use a default block size of 8192.
> 8192 is bigger than the MTU on most cards so it results in fragmentation
> or it emits jumbo packets. It's unclear how both network and server
> would react to this.
> Moreover the optimal packet size is in any case:
> k * (mtu - ip_header_size - udp_header_size - tftp_header_size)
> where k is some number. Only these number result in fully sized packets.
> k=3D1 result in best available option for non-fragmented packets. k > 1
> can create some preload by abusing fragmentation.
> Note that some servers do preload by other means and k > 1 with such
> servers would result in slowdown.

Hi,

I believe server would split the packets into multiple fragment, each
within mtu to pass through network, and client assemble them to get
the original packet. Large block would reduce the number of
handshakes, and since nic has buffer to cache multiple packets, it
allows network driver and nic card to work in parallel and thus hide
some of the network traffic.

Perhaps users with real UEFI implementation can try out different
block size setting and reports the result.

--=20
Best wishes
Bean

