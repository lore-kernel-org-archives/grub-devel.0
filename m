Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZPlTX-0000ZQ-Rh
	for mharc-grub-devel@gnu.org; Thu, 13 Aug 2015 01:54:51 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57897)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <goofy@gmx.li>) id 1ZPlTV-0000ZF-EV
	for grub-devel@gnu.org; Thu, 13 Aug 2015 01:54:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <goofy@gmx.li>) id 1ZPlTQ-0005yh-F7
	for grub-devel@gnu.org; Thu, 13 Aug 2015 01:54:49 -0400
Received: from mout.gmx.net ([212.227.15.18]:65171)
	by eggs.gnu.org with esmtp (Exim 4.71) (envelope-from <goofy@gmx.li>)
	id 1ZPlTQ-0005yW-5s
	for grub-devel@gnu.org; Thu, 13 Aug 2015 01:54:44 -0400
Received: from [172.25.17.1] ([62.152.190.106]) by mail.gmx.com (mrgmx001)
	with ESMTPSA (Nemesis) id 0MgbTj-1ZCLcz3Qvv-00NxKU for
	<grub-devel@gnu.org>; Thu, 13 Aug 2015 07:54:42 +0200
To: grub-devel@gnu.org
From: Goofy <goofy@gmx.li>
Subject: Bug with the locale path
Message-ID: <55CC3134.5020706@gmx.li>
Date: Thu, 13 Aug 2015 07:55:00 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:40.0) Gecko/20100101
	Thunderbird/40.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K0:cQy5etPcbOG8+8lrWmjReIlyVBbXJzLGdZl/ZANFUbaMR2Kl5WT
	zfNuZ/RtzI7Vqx1FUxTHruy2f0V7O33UzOn5PGWq5GwpaZcU0QLlSrOb6HOSLZol0VvW2t1
	999aHjM0Xk+4puK112OXAj/P1gOhQXinjt6caFcx+Xo2vpDiEEYmv/n9rgeL/4ckUjiEVoz
	wqC/GfZAeTbmeQj3QERcQ==
X-UI-Out-Filterresults: notjunk:1;V01:K0:xVI/5hYnqnM=:QSQqie7oIi/X8nTXiCP6v8
	08EXKKR/G4WL7DeAF+8eZEDg3Lmwrj/Jw93LyJAyp+NArgsB3nCHRq4sfeSRS00ZtNMRqbO0p
	EZaNSSUq7nI/AdePnncI7FicPjcHL+DF0oB8JT5pgWl9T3eEApBN89Mm+nQ041/3gahLg65hH
	a7f1eMA2LmieczI+WGXQJCzYjUta2Y0lIv8ggsh8oy3S4qw8BBGLRHLwnqZpRXT6o/m9d7WID
	SJvRkW5uABaAvt9H99c+DrQmKivpz7CHK3tC+AiM6SOGSBSnjGrwdnqQ6+eD6OwcsOpr4tuLJ
	MxG1c+zrDWcZnENm+pzKkATwYM3bpyp6Kvn1f4LZTLkKQqdRp5qLC3p7fZh07ZX1OaxP2J3Lk
	KrUhodGdpltik9Ybc5I95t1F66qE1K1ZbG3rV+lBN07a6CVrt4aXYHR6O4YqA4meqPr7qWEP/
	m+5KA1tzflJn6+3Hi5JiW0CKkEYeTf0FcyGoOXME52mQ96y3lbmkVPLEHiYtGvGijTJ/4G+w5
	CuGo4Db+rpzQgsSPb+2T3+lRTK0XbEb+2YDMhFcVLF+GEztVKNTBOJpl9GfPQqhE2U1w/ZWGQ
	e9tRQpuWRD2rpBaBeCYfB86g6RT3zTcNQ+tAxZRO7bjqaz1oVOvjdWsvcfJ2/qjgRKeXUbUHD
	kAU5eaLz0eB6fmVaIpjha6HMkz/rw+oG2uzpo0ZdT99bWU3CuginsznELmqb26CkaU3R8Yw76
	iVd7DoCR9iqn0w/SeSPhdhiDGAR2WBDI9FeGhA==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 212.227.15.18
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
X-List-Received-Date: Thu, 13 Aug 2015 05:54:50 -0000

Hello,

i play around with the grub 2.02~Beta2 and i think there is a litte bug ?
i configure the paket with the following line
./configure --prefix=  --datarootdir=/usr/share 
--localedir=/usr/share/locale

but if i want to install grub with

# grub-install /dev/sda
Installing for i386-pc platform.
grub-install: warning: cannot open directory `/usr/local/share/locale': 
File or Directory not found

but in the config.log is

....
   $ ./configure --prefix= --datarootdir=/usr/share 
--localedir=/usr/share/locale

....

localedir='/usr/share/locale'
#define LOCALEDIR "/usr/share/locale"



