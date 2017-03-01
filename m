Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cj0iJ-0006nz-4t
	for mharc-grub-devel@gnu.org; Wed, 01 Mar 2017 04:38:27 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33720)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthias.lange@kernkonzept.com>) id 1cj0iF-0006lC-W2
	for grub-devel@gnu.org; Wed, 01 Mar 2017 04:38:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthias.lange@kernkonzept.com>) id 1cj0iB-0006wN-1y
	for grub-devel@gnu.org; Wed, 01 Mar 2017 04:38:23 -0500
Received: from serv1.kernkonzept.com ([88.99.87.17]:59191
	helo=mx1.kernkonzept.com)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <matthias.lange@kernkonzept.com>)
	id 1cj0iA-0006tx-QL
	for grub-devel@gnu.org; Wed, 01 Mar 2017 04:38:18 -0500
Received: from [178.24.73.78] (helo=[10.22.3.41])
	by mx1.kernkonzept.com with esmtpsa
	(TLSv1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.88)
	id 1cj0i5-0001rn-7V; Wed, 01 Mar 2017 10:38:13 +0100
Subject: Re: 8250 memory mapped UART
To: Andrei Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>, gailu96@gmail.com
References: <CAOifn+0hvLNJvPBW-XRwDKUGNVOpxHKKKYEp4EYjKAKxOYO6Kw@mail.gmail.com>
	<CAOifn+0ZbGJFgF916_kOLL-iRX5-Ca_49dR9hozPXoR5EBZWfw@mail.gmail.com>
	<CAA91j0UAK8ihK0hrHJsr8a+UQ78Ri6XgKHyvWu+6NrQgCF_zCA@mail.gmail.com>
From: Matthias Lange <matthias.lange@kernkonzept.com>
Message-ID: <947f7550-489b-0d54-dd43-422f01fdc7c6@kernkonzept.com>
Date: Wed, 1 Mar 2017 10:38:11 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.7.0
MIME-Version: 1.0
In-Reply-To: <CAA91j0UAK8ihK0hrHJsr8a+UQ78Ri6XgKHyvWu+6NrQgCF_zCA@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 88.99.87.17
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
X-List-Received-Date: Wed, 01 Mar 2017 09:38:25 -0000

Hi,

On 03/01/2017 08:00 AM, Andrei Borzenkov wrote:
> please test patches from Matthias Lange
> 
> https://lists.gnu.org/archive/html/grub-devel/2017-02/msg00104.html
> 
> 
> On Wed, Mar 1, 2017 at 9:15 AM, Gailu Singh <gailu96@gmail.com> wrote:
>> Hi Experts,
>>
>> I am using GRUB2 on intel apollo lake board. This board does not have IO
>> mapped uart instead it has 8250 memory mapped UART.

Could you share some details about the board?

>> GRUB2 does not recognize memory mapped uart and gives error ("serial port
>> COM0 not found). There is a 8250 memory mapped driver available in coreboot.
>> Is it possible to port that driver to Grub2?

My patch set adds support for 8250 MMIO PCI cards. Is the UART on your
board connected via PCI?

Best,
Matthias.

