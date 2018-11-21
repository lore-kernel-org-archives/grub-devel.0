Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gPTIh-00010j-Jx
	for mharc-grub-devel@gnu.org; Wed, 21 Nov 2018 09:16:19 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50768)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gPTIe-000105-KO
	for grub-devel@gnu.org; Wed, 21 Nov 2018 09:16:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gPTIb-0002rs-VX
	for grub-devel@gnu.org; Wed, 21 Nov 2018 09:16:16 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:55988)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gPTIb-0002k4-Jv
	for grub-devel@gnu.org; Wed, 21 Nov 2018 09:16:13 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57608 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1874859AbeKUOOf convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Wed, 21 Nov 2018 15:14:35 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 21 Nov 2018 15:14:33 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Lee Jones <lee.jones@linaro.org>
Cc: Fu Wei Fu <fu.wei@linaro.org>, Leif Lindholm <leif.lindholm@linaro.org>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	Julien Grall <julien.grall@arm.com>
Subject: Re: [PATCH v3 (part 2)] =?utf-8?Q?generic?=
	=?utf-8?Q?=2Fblocklist=3A_Fix_implicit_declaration_of_function_=E2=80=98g?=
	=?utf-8?Q?rub=5Ffile=5Ffilter=5Fdisable=5Fcompression'?=
Message-ID: <20181121141433.2i2plkzdrvfjmaao@tomti.i.net-space.pl>
References: <20181114192919.24655-1-leif.lindholm@linaro.org>
	<CADyBb7uFY5dmc8buKtR9P530FxcNkAREB6RsouPRD5TYxz8TCg@mail.gmail.com>
	<20181116140737.wuox7v63y6lt2ymt@tomti.i.net-space.pl>
	<20181120104656.GN3513@dell> <20181120113819.GS3513@dell>
	<20181120123701.GW3513@dell>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <20181120123701.GW3513@dell>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Wed, 21 Nov 2018 14:16:18 -0000

On Tue, Nov 20, 2018 at 12:37:01PM +0000, Lee Jones wrote:
> From: Lee Jones <lee.jones@linaro.org>
>
> generic/blocklist: Fix implicit declaration of function =E2=80=98grub=
_file_filter_disable_compression'
>
> grub_file_filter_disable_compression() no longer exists.
>
> Signed-off-by: Lee Jones <lee.jones@linaro.org>

Pushed with two minor changes. Thanks a lot!

Daniel

