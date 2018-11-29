Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gSLFR-0000Lo-Pd
	for mharc-grub-devel@gnu.org; Thu, 29 Nov 2018 07:16:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60349)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gSLFO-0000K8-U9
	for grub-devel@gnu.org; Thu, 29 Nov 2018 07:16:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gSLFK-00050f-0t
	for grub-devel@gnu.org; Thu, 29 Nov 2018 07:16:46 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:55268)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gSLFJ-000508-NE
	for grub-devel@gnu.org; Thu, 29 Nov 2018 07:16:41 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	wATBxski147294; Thu, 29 Nov 2018 12:16:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=NVyeN53/FdAdQ3l/17b7LO/Ie8bbwoyx/sbrNi2O/ww=;
	b=ehHe6MsiHGA5vVEflJWft/D26JNh1XvqKdLGlcRwuzehOfnS7U9m5Eplyz5CycuUiEmv
	lo+AD4J33/vNUXsDCxe2Uc96qRDBAoQ014+xkCcKf7hjjMVV8NLECClgXO/oObtse7dt
	MZzraI8clK8iN+D1VUyDuzS7QmCj8d5fbWJUmAyp51VFZWOsP5RDbwljXyhGio4sXr3e
	uA2v4mMTMOsPY6+g0tvR+xog2FEePx5arLaaVL5WXIYVOinkls/XSyKgPWG0mkA8W1m7
	P0McbT+gcv934R598vz/nQ1E1VSr3FkpoWRrmeixXRo3pAztUGQrCXD3Tak3xo20Ic8d
	iA== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp2130.oracle.com with ESMTP id 2nxx2ufvpj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 29 Nov 2018 12:16:38 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id wATCGbZN029906
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 29 Nov 2018 12:16:37 GMT
Received: from abhmp0012.oracle.com (abhmp0012.oracle.com [141.146.116.18])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id wATCGbhA009671;
	Thu, 29 Nov 2018 12:16:37 GMT
Received: from tomti.i.net-space.pl (/10.175.193.102)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 29 Nov 2018 04:16:36 -0800
Date: Thu, 29 Nov 2018 13:16:32 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Hans van Kranenburg <hans@knorrie.org>
Cc: Juergen Gross <jgross@suse.com>, grub-devel@gnu.org,
	xen-devel@lists.xen.org, phcoder@gmail.com, roger.pau@citrix.com
Subject: Re: [PATCH v6 16/20] grub-module-verifier: Ignore all_video for xenpvh
Message-ID: <20181129121632.4zro3ckfiax24bv2@tomti.i.net-space.pl>
References: <20181128135530.32545-1-jgross@suse.com>
	<20181128135530.32545-17-jgross@suse.com>
	<d20b96de-bdf0-3a7b-fdef-1f65eac5fc61@knorrie.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d20b96de-bdf0-3a7b-fdef-1f65eac5fc61@knorrie.org>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9091
	signatures=668686
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1811290105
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
X-List-Received-Date: Thu, 29 Nov 2018 12:16:47 -0000

On Wed, Nov 28, 2018 at 11:21:54PM +0100, Hans van Kranenburg wrote:
> On 11/28/18 2:55 PM, Juergen Gross wrote:
> > From: Hans van Kranenburg <hans@knorrie.org>
> >
> > This solves the build failing with "Error: no symbol table and no
> > .moddeps section"
> >
> > Also see:
> > - 6371e9c10433578bb236a8284ddb9ce9e201eb59
> > - https://savannah.gnu.org/bugs/?49012
> >
> > Signed-off-by: Hans van Kranenburg <hans@knorrie.org>
> > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>
> Just a small detail... The xenpvh in the subject was not renamed to
> xen_pvh. That can probably be fixed up while committing. :)

Yeah, I can do that...

Daniel

