Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nrvss-00077x-FU
	for mharc-grub-devel@gnu.org; Wed, 17 Mar 2010 12:14:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nrvsp-00075A-Hd
	for grub-devel@gnu.org; Wed, 17 Mar 2010 12:14:11 -0400
Received: from [140.186.70.92] (port=50317 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nrvsm-00071x-Jw
	for grub-devel@gnu.org; Wed, 17 Mar 2010 12:14:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bruce.dubbs@gmail.com>) id 1Nrvsl-0001a0-KE
	for grub-devel@gnu.org; Wed, 17 Mar 2010 12:14:08 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:46151)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bruce.dubbs@gmail.com>) id 1Nrvsl-0001Zq-G6
	for grub-devel@gnu.org; Wed, 17 Mar 2010 12:14:07 -0400
Received: by vws18 with SMTP id 18so228505vws.0
	for <grub-devel@gnu.org>; Wed, 17 Mar 2010 09:14:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:content-type
	:content-transfer-encoding;
	bh=3w0MFGc9R4VprldjQjMBs0sO/SOpNUrTxHPvFZ9+zwE=;
	b=pnXMcGPS7rlbszf1Reqj5A60cDSBPpdE3TJNtk2mbtPL/QHmDtlq7yYkI3fbLZJIlE
	0GbUi0fSOx0ue3UzFmeLFZhC/kqmpmlH061C0RpJJRDpgpU8khmrUiYchvw1HfScGrDY
	E8vSCKH66ZWUlSw7pDQ2Y+GZPTMtr57i/yCOg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type:content-transfer-encoding;
	b=AUbRSIx65kiyrC0KrdpkC/GhZIm0AhimN4XfvBWSnm7xTRJEk8PQ4giPYFwo9F5wTk
	eKEpNk3GsbyUvWD9+wtNz0uw4lYQ59896TyZR+wv2FYKTMkLnhLRLS9b/1kwCeQqu5MU
	zQ5bqghOsn8sk3qvjxY4IPG1H6fQO3N/t3NVs=
Received: by 10.220.121.136 with SMTP id h8mr442746vcr.84.1268842446592;
	Wed, 17 Mar 2010 09:14:06 -0700 (PDT)
Received: from [192.168.0.75] (cpe-24-174-180-111.satx.res.rr.com
	[24.174.180.111])
	by mx.google.com with ESMTPS id 22sm1376296ywh.46.2010.03.17.09.14.05
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 17 Mar 2010 09:14:05 -0700 (PDT)
Message-ID: <4BA0FFCC.3000109@gmail.com>
Date: Wed, 17 Mar 2010 11:14:04 -0500
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Broken build
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 17 Mar 2010 16:14:11 -0000

With the addition of the internationalization code, building GRUB in a 
separate directory fails.

mkdir build
cd build
../configure
make

cd .. && /usr/bin/xgettext -ctranslate --from-code=utf-8 -o 
../po/grub.pot -f ../po/POTFILES --keyword=_ --keyword=N_
/usr/bin/xgettext: error while opening "../po/POTFILES" for reading: No 
such file or directory
make: *** [../po/grub.pot] Error 1


This is a regression from GRUB-1.97.2

   -- Bruce


