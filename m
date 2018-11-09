Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gLD3h-0007vz-Fb
	for mharc-grub-devel@gnu.org; Fri, 09 Nov 2018 15:07:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60620)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gLD3f-0007vp-Kw
	for grub-devel@gnu.org; Fri, 09 Nov 2018 15:07:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gLD3b-0007jD-Iy
	for grub-devel@gnu.org; Fri, 09 Nov 2018 15:07:11 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:59740)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gLD3b-0007hh-7h
	for grub-devel@gnu.org; Fri, 09 Nov 2018 15:07:07 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	wA9K4AKt085527; Fri, 9 Nov 2018 20:07:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=rw8oOXcEFJvTHlho0H7QpFhDIFlI7fVHmT7zKDPZehk=;
	b=rL+uK9ZbgLNZF+9bH4PKZTFRokzje+vftpFYCpW1MIr/eOOgQJ79unooulUoYH93p4+l
	EbtMOufAarFjReuoTAghYNidldFW256lU7hg/8whj5DgWjHRdKXJHRHShQDTQT3SVDyu
	X6UKcDb14z+p/apwFt4VXWcS9Yuj9YJKSSmXwncNY4Bhjo/9EwcuZpv0FcmSKw0Tl92Q
	m3hcFhsArPZWj457rbFe+l1iFYCfmEZdsLPbzWlr2oXEoGfe3gVbHXhjlgMbY3tb51xA
	3HAJS526KGMzr/XhdBszOZzV24ucayEbOPPx+xgpRdMnrWfGYgYQXkFTDI9FsKcDGIse
	eQ== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by aserp2120.oracle.com with ESMTP id 2nh3mq911g-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 09 Nov 2018 20:07:04 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id wA9K73jp032257
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 9 Nov 2018 20:07:03 GMT
Received: from abhmp0019.oracle.com (abhmp0019.oracle.com [141.146.116.25])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id wA9K736v014631;
	Fri, 9 Nov 2018 20:07:03 GMT
Received: from olila.i.net-space.pl (/10.175.209.204)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 09 Nov 2018 12:07:02 -0800
Date: Fri, 9 Nov 2018 21:06:58 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	hans@knorrie.org
Subject: Re: [PATCH v4 17/19] xen_pvh: support building a standalone image
Message-ID: <20181109200658.GI4363@olila.i.net-space.pl>
References: <20181102123738.16395-1-jgross@suse.com>
	<20181102123738.16395-18-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181102123738.16395-18-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9072
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=883
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1811090180
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 141.146.126.78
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
X-List-Received-Date: Fri, 09 Nov 2018 20:07:12 -0000

On Fri, Nov 02, 2018 at 01:37:36PM +0100, Juergen Gross wrote:
> Support mkimage for xen_pvh.
>
> In order to avoid using plain integers for the ELF notes use the
> available Xen include instead. While at it replace the plain numbers
> for Xen PV mode, too.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
> V2: some style adjustments (Daniel Kiper)
>     use defines for elf-notes (Daniel Kiper)

Thanks a lot! However, I would like to ask you to move the
latter to separate patch. You can retain my RB though.

Daniel

