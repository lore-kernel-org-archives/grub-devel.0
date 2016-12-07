Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cETBL-0000Aa-52
	for mharc-grub-devel@gnu.org; Tue, 06 Dec 2016 22:46:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51333)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1cETBI-0000AJ-Re
	for grub-devel@gnu.org; Tue, 06 Dec 2016 22:46:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1cETBE-00006B-UG
	for grub-devel@gnu.org; Tue, 06 Dec 2016 22:46:08 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:24947)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <konrad.wilk@oracle.com>)
	id 1cETBE-00005U-Kk
	for grub-devel@gnu.org; Tue, 06 Dec 2016 22:46:04 -0500
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id uB73jwUF002463
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Wed, 7 Dec 2016 03:45:59 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0021.oracle.com (8.13.8/8.14.4) with ESMTP id uB73jwjE005116
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Wed, 7 Dec 2016 03:45:58 GMT
Received: from abhmp0006.oracle.com (abhmp0006.oracle.com [141.146.116.12])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id uB73jvSk023603;
	Wed, 7 Dec 2016 03:45:57 GMT
Received: from [192.168.2.117] (/209.6.196.81)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 06 Dec 2016 19:45:57 -0800
User-Agent: K-9 Mail for Android
In-Reply-To: <1481064781-16949-1-git-send-email-daniel.kiper@oracle.com>
References: <1481064781-16949-1-git-send-email-daniel.kiper@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Subject: Re: [MULTIBOOT2 DOC PATCH v3 00/13] multiboot2: Update documentation
From: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
Date: Tue, 06 Dec 2016 22:45:54 -0500
To: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
	xen-devel@lists.xenproject.org
CC: andrew.cooper3@citrix.com, arvidjaar@gmail.com, eric.snowberg@oracle.com, 
	jgross@suse.com, phcoder@gmail.com, seth.goldberg@oracle.com, tsoome@me.com
Message-ID: <59D2A79F-82A8-41D4-9FDE-0C3DDF8678CF@oracle.com>
X-Source-IP: aserv0021.oracle.com [141.146.126.233]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
	[fuzzy]
X-Received-From: 156.151.31.81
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
X-List-Received-Date: Wed, 07 Dec 2016 03:46:09 -0000

On December 6, 2016 5:52:48 PM EST, Daniel Kiper <daniel=2Ekiper@oracle=2Ec=
om> wrote:
>Hi,
>
>This updated patch series adds description of the Multiboot2 protocol
>new
>features and fixes some issues found here and there=2E
>
>It applies to multiboot2 branch in GRUB2 git tree=2E

Why not the master one?

>
>Here is short list of changes since v2:
>  - new patches: 01, 02,
>  - changed patches: 07=2E
>

How about the rename of the file? Or would it make sense to do that in som=
e other followup patches?

Thanks!


