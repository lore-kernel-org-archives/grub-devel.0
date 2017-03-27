Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1csUzh-0005h0-RO
	for mharc-grub-devel@gnu.org; Mon, 27 Mar 2017 09:47:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54961)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gobnat@optusnet.com.au>) id 1csPJt-00059b-Tu
	for grub-devel@gnu.org; Mon, 27 Mar 2017 03:44:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gobnat@optusnet.com.au>) id 1csPJq-0001nU-3G
	for grub-devel@gnu.org; Mon, 27 Mar 2017 03:44:06 -0400
Received: from mail108.syd.optusnet.com.au ([211.29.132.59]:36690)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gobnat@optusnet.com.au>) id 1csPJp-0001mx-Os
	for grub-devel@gnu.org; Mon, 27 Mar 2017 03:44:02 -0400
Received: from [192.168.1.201] (d27-99-85-228.bla2.nsw.optusnet.com.au
	[27.99.85.228]) (Authenticated sender: brendanscott@optusnet.com.au)
	by mail108.syd.optusnet.com.au (Postfix) with ESMTPA id 794B81A1D26
	for <grub-devel@gnu.org>; Mon, 27 Mar 2017 18:43:54 +1100 (AEDT)
To: grub-devel@gnu.org
From: gobnat <gobnat@optusnet.com.au>
Subject: Please add better line editing
Message-ID: <2a54ef89-067e-1138-74ac-3c0ebceeba9b@optusnet.com.au>
Date: Mon, 27 Mar 2017 18:43:14 +1100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.8.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Optus-CM-Score: 0
X-Optus-CM-Analysis: v=2.2 cv=VbSHBBh9 c=1 sm=1 tr=0
	a=fkquRSPAAT/RODeq77RjtA==:117 a=fkquRSPAAT/RODeq77RjtA==:17
	a=IkcTkHD0fZMA:10 a=HVtdfyz6oDH1RFw5pQoA:9 a=QEXdDO2ut3YA:10
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 211.29.132.59
X-Mailman-Approved-At: Mon, 27 Mar 2017 09:47:36 -0400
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
X-List-Received-Date: Mon, 27 Mar 2017 07:44:06 -0000

Hi

I've had trouble with booting my system recently and have had to edit the parameters during boot. I have a long boot line (kernel text + 115 chars of optional params) and getting to the right place (about char 80) is very tedious. The key repeat seems to be very slow. It also buffers the key repeats. I release the key and the cursor continues moving for several seconds. I need to press the arrow key, hold it down and guess when it's going to get where I want it.

Also nice to have would be ctrl+left/right to navigate one "word" at a time.

Thanks

Brendan


