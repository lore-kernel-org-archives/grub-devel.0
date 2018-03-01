Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1erQEY-0000nL-MH
	for mharc-grub-devel@gnu.org; Thu, 01 Mar 2018 10:35:02 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51300)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1erQEW-0000lA-DA
	for grub-devel@gnu.org; Thu, 01 Mar 2018 10:35:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1erQEQ-0005iG-LA
	for grub-devel@gnu.org; Thu, 01 Mar 2018 10:35:00 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:44699)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1erQEQ-0005gB-Cf
	for grub-devel@gnu.org; Thu, 01 Mar 2018 10:34:54 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1erQEO-001Vjn-8T>; Thu, 01 Mar 2018 16:34:52 +0100
Received: from suse-laptop.physik.fu-berlin.de ([160.45.32.140])
	by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1erQEN-000Qmb-VK>; Thu, 01 Mar 2018 16:34:52 +0100
Subject: Re: Bug#891773: Related bug #871229 (but it didn't break my system))
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: Diederik de Haas <didi.debian@cknow.org>
Cc: Colin Watson <cjwatson@debian.org>, 891773@bugs.debian.org,
	Eric Snowberg <eric.snowberg@oracle.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
References: <2977502.WqScPzveZc@bagend>
	<196b630f-5e4d-68c3-10f0-535cf13bf226@physik.fu-berlin.de>
	<6d7e30e7-f2ec-9248-a287-0272caed6d75@physik.fu-berlin.de>
	<2507110.GBoe0yDkvN@bagend>
	<9b3fa8fd-4648-e064-f09b-0bda6c9ba8f5@physik.fu-berlin.de>
	<6d7a5543-eee6-76db-c969-1389a974b901@physik.fu-berlin.de>
	<f0a70299-3d11-110e-b9c0-7d9daea5166e@physik.fu-berlin.de>
Message-ID: <2709491b-7294-e1af-b8a0-fb6581c9bb1f@physik.fu-berlin.de>
Date: Thu, 1 Mar 2018 16:34:51 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
In-Reply-To: <f0a70299-3d11-110e-b9c0-7d9daea5166e@physik.fu-berlin.de>
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Originating-IP: 160.45.32.140
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 130.133.4.66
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
X-List-Received-Date: Thu, 01 Mar 2018 15:35:01 -0000

On 03/01/2018 04:06 PM, John Paul Adrian Glaubitz wrote:
> Let me test a patch.

The problem is that of_path is empty here and the strcat tries
to append "disk" to an empty buffer which fails.

This fixes it for me:

diff --git a/grub-core/osdep/linux/ofpath.c b/grub-core/osdep/linux/ofpath.c
index 1c30e7233..da0000f0f 100644
--- a/grub-core/osdep/linux/ofpath.c
+++ b/grub-core/osdep/linux/ofpath.c
@@ -389,8 +389,13 @@ of_path_of_nvme(const char *sys_devname __attribute__((unused)),
      }
  
    of_path = find_obppath (sysfs_path);
+
+  if(of_path)
+    strcat (of_path, disk);
+  else
+    of_path = strdup(disk);
+
    free (sysfs_path);
-  strcat (of_path, disk);
    return of_path;
  }

root@trlin:..glaubitz/grub> ./grub-probe --device /dev/nvme0n1 --target=hints_string
--hint-ieee1275='ieee1275//disk@1'
root@trlin:..glaubitz/grub>

I'll send a patch upstream.

Adrian

-- 
  .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

