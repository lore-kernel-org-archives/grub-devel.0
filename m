Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SNGE6-0004RV-KN
	for mharc-grub-devel@gnu.org; Thu, 26 Apr 2012 00:22:42 -0400
Received: from eggs.gnu.org ([208.118.235.92]:52561)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SNGE4-0004RK-2r
	for grub-devel@gnu.org; Thu, 26 Apr 2012 00:22:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SNGE2-0004eN-6d
	for grub-devel@gnu.org; Thu, 26 Apr 2012 00:22:39 -0400
Received: from mail-qa0-f41.google.com ([209.85.216.41]:65191)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SNGE1-0004dy-VZ
	for grub-devel@gnu.org; Thu, 26 Apr 2012 00:22:38 -0400
Received: by qabg27 with SMTP id g27so1929392qab.0
	for <grub-devel@gnu.org>; Wed, 25 Apr 2012 21:22:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=pLHvAa0lx6OwXaCuyV6jIT71stNzPRE0ejYmsjAoAwY=;
	b=ffELKhLuxhRoD+qqvaPz/Ao5B2ILzrw/EWjuvz/uHyf5h/8oLYdwubWNHzSa6fl1gg
	plNDnzXUxMLvizxl2BjgwMKzav6y4eozjQEdo84opPfmCM+o1cduOeim8vcpP//7gPvz
	bSIzKK3nU2EtbuTIdm0Pcfzgi80sVcZpyp8IgRYVNiLXxajdn50V5LrX0+kFVwPoFoik
	oW9O4M41wL+hQeSmIU/Y32jGm6c4deGxfS8aymuzWvffeV1C8JcUImhnC0iNRHh8zWA5
	ixiNvVGUyjs6ecLfHt3ytyugprC4W/3UQAcr69xMBE4rt7PXTUiUTb8rXDahOsFGfldT
	PARQ==
MIME-Version: 1.0
Received: by 10.229.111.66 with SMTP id r2mr1144439qcp.140.1335414155352; Wed,
	25 Apr 2012 21:22:35 -0700 (PDT)
Received: by 10.229.35.9 with HTTP; Wed, 25 Apr 2012 21:22:35 -0700 (PDT)
In-Reply-To: <BB30CFAB-F476-4C1A-A0B0-1CBDAEE1318A@oracle.com>
References: <CAHonLzhmt8U_H0vk3UPg-5pmsE3TdNQMi1OdaRg+0Qe53gUY7g@mail.gmail.com>
	<CAF-6-Q38QHQ-mZOdcxM1cYo1y9NmoN4hzy1yiODBv-DidmecSw@mail.gmail.com>
	<040FDB2A-4241-48C8-BCE3-D39A1786AE78@oracle.com>
	<CAF-6-Q24uJk2NzDgBuYg+1EuHMroiXxRoWXFTJT=TjMX6ejqtA@mail.gmail.com>
	<4F986102.8070106@gmail.com>
	<CAF-6-Q3zsWawEn_zs0NiGK6BzQYn6q+OPyVFYcRZam2V9MVeGw@mail.gmail.com>
	<BB30CFAB-F476-4C1A-A0B0-1CBDAEE1318A@oracle.com>
Date: Thu, 26 Apr 2012 12:22:35 +0800
Message-ID: <CAF-6-Q149gKdWBDw5dfMCuUVoQUFLcDQ37b_E667gVuef6Uw-Q@mail.gmail.com>
Subject: Re: RFC: UEFI/PXE and emulating grub-legacy-uefi-hacked behaviour
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.41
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
X-List-Received-Date: Thu, 26 Apr 2012 04:22:41 -0000

On Thu, Apr 26, 2012 at 12:10 PM, Seth Goldberg
<seth.goldberg@oracle.com> wrote:
> =A0How does this work around the issue? =A0I'm not seeing it -- we call S=
NP directly. =A0We don't go through UDP or any other upper layers in efinet=
. =A0When I did the investigation, I removed ALL other consumers of SNP man=
ually via the efi shell before loading GRUB 2 and still saw packet loss.

Hi,

Normal OS has interrupt handler that removes the packet from nic
buffer as soon as possible, but grub2 is basically single thread and
use pull mode. So we should make the pulling loop as short as
possible. In async mode, if a packet is not found, it has to returned
to upper layer and retry, while in sync mode, the loop is inside the
driver which make it more efficient. It's something like reading 100
bytes from disk is much faster than 100 x 1 byte.


--=20
Best wishes
Bean

