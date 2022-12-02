Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p15Z6-0005VS-Vq
	for mharc-grub-devel@gnu.org; Fri, 02 Dec 2022 07:54:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1p15Z2-0005S1-IX
 for grub-devel@gnu.org; Fri, 02 Dec 2022 07:54:49 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1p15Z1-0003ol-2l
 for grub-devel@gnu.org; Fri, 02 Dec 2022 07:54:48 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
 id 38309460BE3; Fri,  2 Dec 2022 07:54:45 -0500 (EST)
Date: Fri, 2 Dec 2022 07:54:45 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Stefan Berger <stefanb@linux.ibm.com>,
 Glenn Washburn <development@efficientek.com>,
 Diego Domingos <diegodo@linux.vnet.ibm.com>, dja@axtens.net,
 sudhakar@linux.ibm.com
Subject: Re: [PATCH 0/6] Dynamic allocation of memory regions and IBM vTPM v2
Message-ID: <Y4n1lTr8IO9pewYF@csclub.uwaterloo.ca>
References: <20220811174104.1148447-1-diegodo@linux.vnet.ibm.com>
 <20221124175624.kicbqsuesqqjxvjd@tomti.i.net-space.pl>
 <71a82a45-7caa-3149-89a7-7fe11cd01540@linux.ibm.com>
 <663beab6-860e-1afb-5529-91c217c37c94@linux.ibm.com>
 <2ae2e7d7-b86b-4221-3328-3ce0fc4c0893@linux.ibm.com>
 <20221130231947.44624ef5@crass-HP-ZBook-15-G2>
 <90d31915-4714-9707-6051-31c18c3fe6d7@linux.ibm.com>
 <20221201140232.rggn7tryblu3yohd@tomti.i.net-space.pl>
 <2238198b-04de-942f-f814-ff007cc2fde6@linux.ibm.com>
 <20221201144730.he6t5piqqnnv5v6j@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221201144730.he6t5piqqnnv5v6j@tomti.i.net-space.pl>
From: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Received-SPF: pass client-ip=129.97.134.17;
 envelope-from=lsorense@csclub.uwaterloo.ca; helo=caffeine.csclub.uwaterloo.ca
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 02 Dec 2022 12:54:49 -0000

On Thu, Dec 01, 2022 at 03:47:30PM +0100, Daniel Kiper wrote:
> What do you mean by "supported"? It is build tested and, AIUI, all "make check"
> tests pass. Though I am not sure anybody uses this kinda weird target. Well,
> I think I knew but I forgot... :-)

I thought OLPC used openfirware on i386.  Are those things still around?

-- 
Len Sorensen

