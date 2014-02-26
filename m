Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WIUhZ-0007uR-Ax
	for mharc-grub-devel@gnu.org; Tue, 25 Feb 2014 21:58:29 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34652)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WIUhS-0007tT-4d
	for grub-devel@gnu.org; Tue, 25 Feb 2014 21:58:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WIUhM-0007HV-5N
	for grub-devel@gnu.org; Tue, 25 Feb 2014 21:58:22 -0500
Received: from mga09.intel.com ([134.134.136.24]:2565)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WIUhL-0007Gp-Vg
	for grub-devel@gnu.org; Tue, 25 Feb 2014 21:58:16 -0500
Received: from orsmga001.jf.intel.com ([10.7.209.18])
	by orsmga102.jf.intel.com with ESMTP; 25 Feb 2014 18:53:51 -0800
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.97,544,1389772800"; d="scan'208";a="462321694"
Received: from orsmsx105.amr.corp.intel.com ([10.22.225.132])
	by orsmga001.jf.intel.com with ESMTP; 25 Feb 2014 18:58:13 -0800
Received: from orsmsx156.amr.corp.intel.com (10.22.240.22) by
	ORSMSX105.amr.corp.intel.com (10.22.225.132) with Microsoft SMTP Server
	(TLS) id 14.3.123.3; Tue, 25 Feb 2014 18:58:13 -0800
Received: from orsmsx109.amr.corp.intel.com ([169.254.2.231]) by
	ORSMSX156.amr.corp.intel.com ([169.254.8.214]) with mapi id
	14.03.0123.003; Tue, 25 Feb 2014 18:58:13 -0800
From: "Mroczek, Joseph T" <joseph.t.mroczek@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: [PATCH] Make CTRL and ALT keys work as expected on EFI systems
	(version 5).
Thread-Topic: [PATCH] Make CTRL and ALT keys work as expected on EFI systems
	(version 5).
Thread-Index: AQHPMna/LX5Rhk9fQ0StaaPYKSDvOJrG1dEQ
Date: Wed, 26 Feb 2014 02:58:13 +0000
Message-ID: <6D165E863E048E4D86C25F15CEA532978707E64B@ORSMSX109.amr.corp.intel.com>
References: <1393366348-22020-1-git-send-email-pjones@redhat.com>
In-Reply-To: <1393366348-22020-1-git-send-email-pjones@redhat.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.22.254.139]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 134.134.136.24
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
X-List-Received-Date: Wed, 26 Feb 2014 02:58:28 -0000

> From: Peter Jones
> Sent: Tuesday, February 25, 2014 2:12 PM
>=20
> This is version 4.
>=20
> Changes from version 1:
> - handles SHIFT as a modifier
> - handles F11 and F12 keys
> - uses the handle provided by the system table to find our _EX protocol.
>=20
> Changes from version 2:
> - eliminate duplicate keycode translation.
>=20
> Changes from version 3:
> - Do not add the shift modifier for any ascii character between space
>   (0x20) and DEL (0x7f); the combination of the modifier and many of the
>   keys causes it not to be recognized at all.  Specifically, if we
>   include the modifier on any querty punctuation character, i.e.
>   anything the string "~!@#$%^&*()_+{}|:\"<>?" represents in C, it stops
>   being recognized whatsoever.
>=20
> Changes from version 4:
> - Always initialize term->data from locate protocol (i.e. make it
>   unconditional.)
>=20

May I ask you to add one further extension. Add caps lock asserted to the c=
onditions to bring up the menu. If this is not relevant to this patch or yo=
u wont add it, let me know and I will see if I can add on after the patch i=
s accepted.

The reason for this is that there are some system that take as long as 15 m=
inutes to post. Trying to hit a specific key in a small window (even 30s) i=
s difficult. Allowing caps lock to perform the same action as holding shift=
 allows the user to essentially queue the request for the menu. This behavi=
or is consistent with how syslinux/pxelinux works.=20

Thank you for any consideration you can pay this request.

~joe

