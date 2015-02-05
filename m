Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YJL6h-0003m4-FB
	for mharc-grub-devel@gnu.org; Thu, 05 Feb 2015 07:00:27 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46487)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1YJL6b-0003lX-UJ
	for grub-devel@gnu.org; Thu, 05 Feb 2015 07:00:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1YJL6X-00043i-6g
	for grub-devel@gnu.org; Thu, 05 Feb 2015 07:00:21 -0500
Received: from mail.emea.novell.com ([130.57.118.101]:52299)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1YJL6W-00043N-Tm
	for grub-devel@gnu.org; Thu, 05 Feb 2015 07:00:17 -0500
Received: from EMEA1-MTA by mail.emea.novell.com
	with Novell_GroupWise; Thu, 05 Feb 2015 12:00:14 +0000
Message-Id: <54D3695D020000780005D40C@mail.emea.novell.com>
X-Mailer: Novell GroupWise Internet Agent 14.0.1 
Date: Thu, 05 Feb 2015 12:00:13 +0000
From: "Jan Beulich" <JBeulich@suse.com>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Subject: Re: [PATCH 00/18] x86: multiboot2 protocol support
References: <1422640462-28103-1-git-send-email-daniel.kiper@oracle.com>
	<54CF5161020000780005BC77@mail.emea.novell.com>
	<20150203171414.GK29167@olila.local.net-space.pl>
	<54D1E091.1080109@citrix.com>
	<54D1F9AC020000780005CB6F@mail.emea.novell.com>
	<CAEaD8JMXkQadM3W7gVSjHpmYHyV_P2CwYErN8MkdhLyhUoQjFw@mail.gmail.com>
In-Reply-To: <CAEaD8JMXkQadM3W7gVSjHpmYHyV_P2CwYErN8MkdhLyhUoQjFw@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 130.57.118.101
Cc: Juergen Gross <JGross@suse.com>, grub-devel@gnu.org, keir@xen.org,
	ian.campbell@citrix.com, stefano.stabellini@eu.citrix.com,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Daniel Kiper <daniel.kiper@oracle.com>, roy.franz@linaro.org,
	ning.sun@intel.com, david.vrabel@citrix.com,
	xen-devel@lists.xenproject.org, qiaowei.ren@intel.com,
	richard.l.maliszewski@intel.com, gang.wei@intel.com, fu.wei@linaro.org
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
X-List-Received-Date: Thu, 05 Feb 2015 12:00:25 -0000

>>> On 05.02.15 at 12:50, <phcoder@gmail.com> wrote:
> Le 2015-02-04 10:51, "Jan Beulich" <JBeulich@suse.com> a =C3=A9crit :
>>
>> >>> On 04.02.15 at 10:04, <andrew.cooper3@citrix.com> wrote:
>> > On 03/02/2015 17:14, Daniel Kiper wrote:
>> >> On Mon, Feb 02, 2015 at 09:28:49AM +0000, Jan Beulich wrote:
>> >>>>>> On 30.01.15 at 18:54, <daniel.kiper@oracle.com> wrote:
>> >>>>   - xen.efi build will not so strongly depend
>> >>>>     on a given GCC and binutils version.
>> >>> While I can see the possibility of making the binutils version
>> >>> dependency go away (by manually creating the PE header), I can't
>> >>> see how you'd overcome the gcc one: The MS calling convention
>> >>> support is still going to be needed (not having looked at the =
patches
>> >> Right, I forgot about that one.
>> >>
>> >>> themselves yet, I can't see myself accepting the introduction of
>> >>> stubs to convert between calling conventions).
>> >
>> > How about __attribute__((ms_abi)) ?  It would appear to exist for =
this
>> > purpose.
>>
>> But that's the point: Older compilers don't support it. And with
>> compilers supporting it we need no stubs.
>>
> ms_abi has been around for years. What's your minimum compiler requiremen=
t?

4.1

Jan

