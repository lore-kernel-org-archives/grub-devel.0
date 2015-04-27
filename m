Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YmrOl-0002KP-Gh
	for mharc-grub-devel@gnu.org; Mon, 27 Apr 2015 18:21:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36024)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hpa@zytor.com>) id 1YmrOj-0002K1-J6
	for grub-devel@gnu.org; Mon, 27 Apr 2015 18:21:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hpa@zytor.com>) id 1YmrOe-0003Tw-Ud
	for grub-devel@gnu.org; Mon, 27 Apr 2015 18:21:05 -0400
Received: from terminus.zytor.com ([2001:1868:205::10]:52583
	helo=mail.zytor.com) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hpa@zytor.com>) id 1YmrOe-0003Rk-Ie
	for grub-devel@gnu.org; Mon, 27 Apr 2015 18:21:00 -0400
Received: from anacreon.sc.intel.com ([192.55.55.41]) (authenticated bits=0)
	by mail.zytor.com (8.14.8/8.14.5) with ESMTP id t3RMKj4o004567
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES128-SHA bits=128 verify=NO);
	Mon, 27 Apr 2015 15:20:46 -0700
Message-ID: <553EB638.4060704@zytor.com>
Date: Mon, 27 Apr 2015 15:20:40 -0700
From: "H. Peter Anvin" <hpa@zytor.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Thunderbird/31.5.0
MIME-Version: 1.0
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: [syslinux] Using memdisk with grub2 and a gzip-compressed ISO
References: <C7ACECCE-ACED-44D0-BD29-22D9D8FB9941@jabberwocky.com>
	<55396F5E.7090303@zytor.com>
	<20150424061443.3d80329c@opensuse.site>
	<5539B8C1.4030401@zytor.com>
	<20150424064128.71489695@opensuse.site>
	<5539C90A.9000608@zytor.com>
	<CAA91j0Vv5ntaMhTQ5=6Fr4F=3TiqSt+_cuv_aNm7Kg2A7pfmcQ@mail.gmail.com>
In-Reply-To: <CAA91j0Vv5ntaMhTQ5=6Fr4F=3TiqSt+_cuv_aNm7Kg2A7pfmcQ@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:1868:205::10
Cc: The development of GNU GRUB <grub-devel@gnu.org>, syslinux@zytor.com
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
X-List-Received-Date: Mon, 27 Apr 2015 22:21:06 -0000

On 04/23/2015 11:25 PM, Andrei Borzenkov via Syslinux wrote:
> On Fri, Apr 24, 2015 at 7:39 AM, H. Peter Anvin <hpa@zytor.com> wrote:
>> On 04/23/2015 08:41 PM, Andrei Borzenkov wrote:
>>>
>>> CRC+length (in case of gzip) are located immediately after compressed
>>> stream. After stream is decompressed you get location where it ends and
>>> automatically where length is located.
>>>
>>
>> I know.  One could decompress it twice,
> 
> Cannot you incrementally reallocate uncompressed buffer?
> 

That is very hard because of how memory is managed in MEMDISK.

	-hpa



