Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gD9P1-0001RO-Hc
	for mharc-grub-devel@gnu.org; Thu, 18 Oct 2018 10:35:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37939)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gD9Ox-0001Pl-Qv
	for grub-devel@gnu.org; Thu, 18 Oct 2018 10:35:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gD9Ou-0002tb-Ja
	for grub-devel@gnu.org; Thu, 18 Oct 2018 10:35:51 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:60604)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gD9Ou-0002t8-9o
	for grub-devel@gnu.org; Thu, 18 Oct 2018 10:35:48 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w9IET05w060015; Thu, 18 Oct 2018 14:35:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=omTX3D3FWL2RT/HXzTeCWOK+Wbi667Osnminz+1xq3U=;
	b=vnu4x8NM0Uv9EqF2goJOklV2C7vrJG0HaxLhA9PbS8M37enoAlqXqbSXHsbzMLEBMQDn
	8vM1D67dGTqKff5NfYbKdZClIy4YxpkgXBscv3c6oN1hkYrfStDHK9tygvnXrXCVLOXl
	uAjn0QQW6U2By0YRP1iiAskK9ToG4RK7PpyX6/IMO5To1nLM9sEd5mrjk8glFGnMwUlP
	2PyIewnQWafh0tNhGwRgZub+j+akHo0qoQJZ1U7O1yKBdKY8Bp5K2ScIhmT/VtNH0koF
	UE9o7DqTyLDDUztyJXBaFv0pjNgP1+n1u43XlgUy7nXV1wBeTGAOFwpWE0cwal9xaDXp
	xw== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2120.oracle.com with ESMTP id 2n39brpskj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 18 Oct 2018 14:35:46 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w9IEZeou012513
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 18 Oct 2018 14:35:40 GMT
Received: from abhmp0013.oracle.com (abhmp0013.oracle.com [141.146.116.19])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w9IEZdc5014278;
	Thu, 18 Oct 2018 14:35:40 GMT
Received: from olila.i.net-space.pl (/10.175.199.59)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 18 Oct 2018 07:35:39 -0700
Date: Thu, 18 Oct 2018 16:35:35 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	hans@knorrie.org
Subject: Re: [PATCH v2 03/18] xen: carve out grant tab initialization into
	dedicated function
Message-ID: <20181018143535.GG4549@olila.i.net-space.pl>
References: <20181009110317.6022-1-jgross@suse.com>
	<20181009110317.6022-4-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181009110317.6022-4-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9049
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=615
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1810180126
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 156.151.31.85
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
X-List-Received-Date: Thu, 18 Oct 2018 14:35:54 -0000

On Tue, Oct 09, 2018 at 01:03:02PM +0200, Juergen Gross wrote:
> Initialize the grant tab in a dedicated function. This will enable
> using it for PVH guests, too.
>
> Call the new function from grub_machine_init() as this will later
> be common between Xen PV and Xen PVH mode.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

