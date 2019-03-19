Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h6Dbi-0007oF-4g
	for mharc-grub-devel@gnu.org; Tue, 19 Mar 2019 08:12:38 -0400
Received: from eggs.gnu.org ([209.51.188.92]:36932)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h6Dbg-0007o0-Cv
	for grub-devel@gnu.org; Tue, 19 Mar 2019 08:12:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h6Dbf-0007oP-6z
	for grub-devel@gnu.org; Tue, 19 Mar 2019 08:12:36 -0400
Received: from aserp2130.oracle.com ([141.146.126.79]:38598)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1h6Dbe-0007o7-RC
	for grub-devel@gnu.org; Tue, 19 Mar 2019 08:12:35 -0400
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x2JC8e0b134976; Tue, 19 Mar 2019 12:12:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=8l+/STbmxEu4EJato6TRWhRp75HmfCrp9+DZlcnD7/A=;
	b=GxNlVJKMEVIkTFR3H8Q53UYkZUUCLZnd6bh3St3AQDqx1WZ7x/HTwgiA02dF+HEvKHiF
	qJ3ry5EEGUVrm/A7vEu7E6vLwwoULne/4uC+h4xiVCpeEUx+Pv4Hprvi7qbrLTGPz0j8
	LF9aTCDgDXdjOnN207FOR5dcWFcEED2HlLceGfL/8MmiSDLR+34ewXkkqWQNajxawmBZ
	BTTE5Y3U1T/SvFks2mhEud8wo+d3wMa3TmCbZKtiwfS8YQAfrGG7D7bS07P3Zm3ti44u
	mHRMvtbC0eXIUfSXRNpCKOs26VZJmr0JA4NQRWKopHjJaN7o2yk3gwUZx5SyBHp46n4U
	mA== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp2130.oracle.com with ESMTP id 2r8pnemebt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 19 Mar 2019 12:12:33 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id x2JCCR4l003536
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 19 Mar 2019 12:12:27 GMT
Received: from abhmp0015.oracle.com (abhmp0015.oracle.com [141.146.116.21])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x2JCCQub007775;
	Tue, 19 Mar 2019 12:12:26 GMT
Received: from tomti.i.net-space.pl (/10.175.211.126)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 19 Mar 2019 05:12:26 -0700
Date: Tue, 19 Mar 2019 13:12:22 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Colin Watson <cjwatson@ubuntu.com>
Cc: alexander.burmashev@oracle.com, phcoder@gmail.com, grub-devel@gnu.org
Subject: Re: i386 emu build is broken
Message-ID: <20190319121222.wtohrhweuugpaezz@tomti.i.net-space.pl>
References: <20190319110245.xlbr2dlu6ug5pvjy@tomti.i.net-space.pl>
	<20190319112720.bpsc3vo5xtqem5vz@tomti.i.net-space.pl>
	<20190319114904.wmjipvl4564p3o3g@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190319114904.wmjipvl4564p3o3g@riva.ucam.org>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9199
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=970
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1903190090
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 141.146.126.79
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
X-List-Received-Date: Tue, 19 Mar 2019 12:12:37 -0000

On Tue, Mar 19, 2019 at 11:49:05AM +0000, Colin Watson wrote:
> On Tue, Mar 19, 2019 at 12:27:20PM +0100, Daniel Kiper wrote:
> > Hmmm... Last week it built correctly. Do we use latest Gnulib from master?
> > Should not we use specific tag/commit which works for us?
>
> We already pin a particular commit.  See GNULIB_REVISION in
> bootstrap.conf.  docs/grub-dev.texi explains what to do when you need to
> upgrade that.

Ahhh... Right, I forgot about it. Sorry. But then why builds sometimes
work and sometimes do not? Anyway, could you try to investigate the
i386/riscv32 build issues? And this one reported by Chen. I will try to
take a look at this intermittent build issues. If I am able to reproduce
them.

Daniel

