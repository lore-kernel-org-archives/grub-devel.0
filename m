Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zkp1B-0004WR-6M
	for mharc-grub-devel@gnu.org; Sat, 10 Oct 2015 03:56:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46458)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZkWdW-0008R6-7s
	for grub-devel@gnu.org; Fri, 09 Oct 2015 08:18:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZkWdV-0006YP-HL
	for grub-devel@gnu.org; Fri, 09 Oct 2015 08:18:58 -0400
Received: from mail-vk0-x22f.google.com ([2607:f8b0:400c:c05::22f]:33122)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZkWdV-0006YK-DK
	for grub-devel@gnu.org; Fri, 09 Oct 2015 08:18:57 -0400
Received: by vkgd64 with SMTP id d64so50308390vkg.0
	for <grub-devel@gnu.org>; Fri, 09 Oct 2015 05:18:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=DToAEDt1HloUADSsCO0txNnX/8GCBJBIOGtzQDIwlIQ=;
	b=Kf9mSnjUCoBaSF9WpHGK8szOmlIOkY+WUT3vgwVv4HMoBjUoxXFmsfk1tTtfJwXtyT
	zYxXcJlbryBiZjahq89WvqYA/KlVTSI32Adkv/KjQ3DesPrOiPrwSplk5Aio4rHgjwsY
	Xvh83YSCokWUGQYJwkMXgvABhe0e7G0vhUd5aeMcvWnHjfi/nUbtLrruvsa1TYdx5FoZ
	luUIszjA0rnMH7wE3MkuKggBqTeInpcqyOZn9Fn5Ot9kwO1enwzN44Mjq019eEpB1lIh
	QHVdxLNsXd5aNTRExkUSruVHBE5OR6gIcJ4ygn9plN2sFyJ/ghjqTPqk4/a1Cm/BdiOa
	Nvhw==
MIME-Version: 1.0
X-Received: by 10.31.160.5 with SMTP id j5mr8502891vke.107.1444393136843; Fri,
	09 Oct 2015 05:18:56 -0700 (PDT)
Received: by 10.103.80.27 with HTTP; Fri, 9 Oct 2015 05:18:56 -0700 (PDT)
In-Reply-To: <5617AFAF.5020406@gmail.com>
References: <56158B2B.6040205@gmail.com>
	<CAA91j0Uh1tyTG=D6amv=306MQGKDbKuwBz2Zvc99hMioTyj09w@mail.gmail.com>
	<0E11E6D6-2448-4F86-9720-63C115AD08FD@oracle.com>
	<5617AFAF.5020406@gmail.com>
Date: Fri, 9 Oct 2015 15:18:56 +0300
Message-ID: <CAA91j0U-qn1WEVPtjHDkB+kvDeCqN07bfhqPc7AFKLy5SQD5aA@mail.gmail.com>
Subject: Re: GNU GRUB maintenance
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c05::22f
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
X-List-Received-Date: Fri, 09 Oct 2015 12:18:59 -0000

On Fri, Oct 9, 2015 at 3:14 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> It takes too much effort to:
> a) Track if there are any unresolved issues
> b) It takes non-trivial amount of effort to commit once it's reviewed:
> you need to copy patch from mail client to git, do commit, copy
> description and so on

Which is why I usually ask to do 'git send-mail" which can be applied
using "git am". Of course all other points are still valid.

> c) No integration with continous testing systems
>

