Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gZCT5-0005Py-Ec
	for mharc-grub-devel@gnu.org; Tue, 18 Dec 2018 05:19:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58511)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gZCT0-0005OX-Q5
	for grub-devel@gnu.org; Tue, 18 Dec 2018 05:19:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gZCSw-0000an-Ka
	for grub-devel@gnu.org; Tue, 18 Dec 2018 05:19:10 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:35850)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gZCSw-0000Z2-9p
	for grub-devel@gnu.org; Tue, 18 Dec 2018 05:19:06 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	wBIAItib008473; Tue, 18 Dec 2018 10:19:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=1EwQy/xV88dhW1RAdQHO1KfR89m6sjHHNtfN/A4w0W8=;
	b=Y3o7hyN5LIvB3lTDTBe4jzasqicVpPgmWbSUVppAgijJ+XUGJZf3OJL8n88TdvC9DLzT
	qmkBBhGiBNTQbm6+UT8bEg1mfQYjhEGjySXDqZIIFF/8u/d66/UjhH67pS5uwk7v3E4H
	wtPB2mm8W1tu/Vzw7Gyc9XYau28m46qG5lQVif8A0XJfKyb2Gdjh5nQjXxxLc4XWPLQ4
	+fTT0qHOGjooHsJMpYlk9jcRo09UnIGGNmGRPIsrndDCA1YrWY68fu8ojiq40UnnPxTN
	VbL5vez0lzaoOxK7RpVv2W6pgrhQPqKghaQSJOibGJ1Ma7118IV1vSr2aAJXlgFX2MJF
	tg== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2130.oracle.com with ESMTP id 2pcs1tjevp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 18 Dec 2018 10:19:01 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id wBIAIt7I007553
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 18 Dec 2018 10:18:55 GMT
Received: from abhmp0005.oracle.com (abhmp0005.oracle.com [141.146.116.11])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id wBIAIswQ006375;
	Tue, 18 Dec 2018 10:18:55 GMT
Received: from tomti.i.net-space.pl (/10.175.189.231)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 18 Dec 2018 02:18:54 -0800
Date: Tue, 18 Dec 2018 11:18:51 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>, grub-devel@gnu.org
Subject: Re: [PATCH 1/1] grub-core/loader/efi/fdt.c: do not copy random memory
Message-ID: <20181218101851.eedzlfh24c4ofncl@tomti.i.net-space.pl>
References: <20181217210024.1389-1-xypron.glpk@gmx.de>
	<20181217211426.awmzxvgfxr2dlx23@bivouac.eciton.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181217211426.awmzxvgfxr2dlx23@bivouac.eciton.net>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9110
	signatures=668679
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=514
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1812180093
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 156.151.31.86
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
X-List-Received-Date: Tue, 18 Dec 2018 10:19:11 -0000

On Mon, Dec 17, 2018 at 09:14:26PM +0000, Leif Lindholm wrote:
> On Mon, Dec 17, 2018 at 10:00:24PM +0100, Heinrich Schuchardt wrote:
> > We should not try to copy any memory area which is outside of the original
> > fdt. If this extra memory is controlled by a hypervisor this might end
> > with a crash.
> >
> > Signed-off-by: Heinrich Schuchardt <xypron.glpk@gmx.de>
>
> Whoops, yes.
> Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

