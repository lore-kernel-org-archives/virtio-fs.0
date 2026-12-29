Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516600;
	b=VSla86B2MlNXdu2D8YyzxFHewOkh4NcDQO/yiskZ9LrZ4zzrKpyMljNXOnFLeFLwK2qL
	 MsAmlpVqbD3of3pXkzCzwUIEyuuTQ+srSWCxJeuk0XJx5x3jsYrJXd7J3gh73M0t43URf
	 BMoeMGo0DF89+e6W1+RQ2jQm5+ZMHvZOj+A8ooqdY7qL/XU/DrEfgTEJiO5KS0M65KTFl
	 w5NvpilzJ0qIbjEJydos9YoAS0E9REGz90NCUiYzNMMiIHVhv45yedPCFFgeiw5dTqcPS
	 iSOL9RfDX5Ij66POv0JH2j7ClWtFx8tGnzJvDKzKtVifbll8RhCf1PIcutAA786Isrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516600;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=XJAxEizB1mYCFC3Fw27gP8na5pxtCrnRA8IaacnpoTA=;
	b=GnKvTCrjxMn17lLTvNvqJbs5//LbwaS9S+wlYSAfi4s6A+nSfKP/0ZI1ZiUdemuKiFdZ
	 NhuyXHyAbYewlT43a/XLk7l/TaZukeBPJkxp4yM03WsMedQyJu/a8YrAmWz5omRtffdgB
	 xKZu4ZtUlnWzEr1q2HpcU1m9yyc675OPqZ3yxHq8RmSs7Tw906z++NeKhyIdW2XDGhFKx
	 ijZUCJ/zhrwvp+iYjbYC8P3nXbEsCc+y5A8I9gli1V0XzqoJHXgkvQxAz86CC5qIXKQUN
	 1rX4K4GduLdBwQr0+PK4KDAUCqeCET9Hl0giTJSU7+eySBlx9WwExhbwPvlv7PsE89A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E38606A68B;
	Tue, 29 Dec 2026 03:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E38606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: d1bb348e033b11f29a56ed5b684f684d-20261229
X-CTIC-Tags:
	HR_CC_CHARSET, HR_CC_CHARSET_NUM, HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME
	HR_CC_NO_NAME, HR_CHARSET, HR_CHARSET_NUM, HR_CTE_8B, HR_CTT_MISS
	HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME, HR_SJ_DIGIT_LEN
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NAME
	IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, UD_TRUSTED, CIE_BAD
	CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD
	ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:b73e5682-3444-4956-9304-9895020285dd,IP:10,
	URL:25,TC:0,Content:-25,EDM:-20,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,A
	CTION:release,TS:-10
X-CID-INFO: VERSION:1.3.19,REQID:b73e5682-3444-4956-9304-9895020285dd,IP:10,UR
	L:25,TC:0,Content:-25,EDM:-20,RT:0,SF:0,FILE:0,BULK:0,RULE:EDM_GE969F26,AC
	TION:release,TS:-10
X-CID-META: VersionHash:7db8b62,CLOUDID:07e94ec2660f0e6d0bb39d75bcd992bc,BulkI
	D:261229115630Q0YARZ1U,BulkQuantity:0,SF:17|19|38|66|78|81|82|102|127|153|
	865|898,TC:nil,Content:0|15|50|99,EDM:1|19|-100,IP:-2|1,URL:11|82|1,File:n
	il,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:
	0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_AEC,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,
	TF_CID_SPAM_IBB,TF_CID_SPAM_ULN
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d1bb348e033b11f29a56ed5b684f684d-20261229
X-User: liwang@kylinos.cn
Received: from computer.. [(116.128.244.169)] by mailgw.kylinos.cn
	(envelope-from <liwang@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 556133580; Tue, 29 Dec 2026 11:56:25 +0800
From: Li Wang <liwang@kylinos.cn>
To: Miklos Szeredi <miklos@szeredi.hu>,
	"Michael S . Tsirkin" <mst@redhat.com>,
	German Maglione <gmaglione@redhat.com>,
	Vivek Goyal <vgoyal@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>
Cc: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	fuse-devel@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	virtio-fs@lists.linux.dev,
	Li Wang <liwang@kylinos.cn>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v3] virtiofs: DMA-map the reply header from argbuf
Date: Tue, 29 Dec 2026 11:55:50 +0800
Message-Id: <20261229035550.28268-1-liwang@kylinos.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261125093908.48619-1-liwang@kylinos.cn>
References: <20261125093908.48619-1-liwang@kylinos.cn>
X-Mailing-List: virtio-fs@lists.linux.dev
List-Id: <virtio-fs.lists.linux.dev>
List-Post: <mailto:virtio-fs@lists.linux.dev>
List-Help: <mailto:virtio-fs+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-fs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

virtio_fs_enqueue_req() maps fuse_req::out.h in place for
DMA_FROM_DEVICE. The 16-byte header shares a cache line with waitq,
and request_wait_answer() updates waitq while that mapping is active.
DMA rules do not allow a DMA_FROM_DEVICE buffer to share a cache line
with fields the CPU still writes. On a non-coherent DMA path, unmap
of this DMA buffer can corrupt waitq and/or out.h.

virtio-fs already allocates a per-request argbuf for arguments that
cannot be mapped in place. Put out.h in that buffer for reply
requests, DMA-map it from there, and copy it back to req->out.h when
the request completes. fuse_req layout is unchanged, so other FUSE
users are unaffected.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-41eaaf0f-0eb9-4809-99cf-5f83439eb848
Signed-off-by: Li Wang <liwang@kylinos.cn>
---
Ran basic smoke tests as well as the xfstests "generic" "quick" group.

An alternative approach would be to place out.h on its own DMA granule and
start waitq on the following one, allocating the slab at
alignof(struct fuse_req) so those offsets are granule-aligned in memory.
However, this increases struct fuse_req size considerably; for example, on
arm64 (ARCH_DMA_MINALIGN = 128), it grows struct fuse_req from 152-176
bytes to 384 bytes. It also drops 4KB slab density from 23-26 to 10
objects per page, which forces SLUB calculate_order() to allocate order-1
slabs on systems with 8 or more CPUs. Guarding this with
IS_ENABLED(CONFIG_VIRTIO_FS) to affect only virtiofs would put
virtiofs-specific code into common fuse headers. Therefore, v3 does not
take this approach.

For confidential computing, regarding the previous virtiofs implementation,
under the current SWIOTLB codes, map copies the original out.h into a bounce 
buffer, and the device writes to the bounce buffer. Unmap then copies back 
to the original address based on mapping_size, so confidential bounce buffers 
do not overwrite waitq.

Changes since v2:
- Introduce a bounce buffer for out.h allocated in argbuf, avoiding
  changes to the struct fuse_req layout that could affect other fuse
  users.

Changes since v1:
- Use dma_from_device_group_begin/end instead of aligned attributes.
- Drop Fixes and Cc: stable tags.
- Update the commit message.

 fs/fuse/virtio_fs.c | 39 ++++++++++++++++++++++++++++-----------
 1 file changed, 28 insertions(+), 11 deletions(-)

diff --git a/fs/fuse/virtio_fs.c b/fs/fuse/virtio_fs.c
index d247a02cdca9..8fec33eac514 100644
--- a/fs/fuse/virtio_fs.c
+++ b/fs/fuse/virtio_fs.c
@@ -702,6 +702,7 @@ static int copy_args_to_argbuf(struct fuse_req *req, gfp_t gfp)
 	unsigned int num_in;
 	unsigned int num_out;
 	unsigned int in_len;
+	unsigned int out_hdr_len = 0;
 	unsigned int out_len;
 	unsigned int i;
 
@@ -710,7 +711,10 @@ static int copy_args_to_argbuf(struct fuse_req *req, gfp_t gfp)
 	in_len = fuse_len_args(num_in, (struct fuse_arg *) args->in_args);
 	out_len = fuse_len_args(num_out, args->out_args);
 
-	req->argbuf = kmalloc(in_len + out_len, gfp);
+	if (test_bit(FR_ISREPLY, &req->flags))
+		out_hdr_len = sizeof(req->out.h);
+
+	req->argbuf = kmalloc(in_len + out_hdr_len + out_len, gfp);
 	if (!req->argbuf)
 		return -ENOMEM;
 
@@ -727,7 +731,7 @@ static int copy_args_to_argbuf(struct fuse_req *req, gfp_t gfp)
 	 * region so that an unwritten reply yields zeroes rather than stale
 	 * heap contents.
 	 */
-	memset(req->argbuf + in_len, 0, out_len);
+	memset(req->argbuf + in_len, 0, out_hdr_len + out_len);
 
 	return 0;
 }
@@ -749,6 +753,8 @@ static void copy_args_from_argbuf(struct fuse_args *args, struct fuse_req *req)
 	num_in = args->in_numargs - args->in_pages;
 	num_out = args->out_numargs - args->out_pages;
 	offset = fuse_len_args(num_in, (struct fuse_arg *)args->in_args);
+	if (test_bit(FR_ISREPLY, &req->flags))
+		offset += sizeof(req->out.h);
 
 	for (i = 0; i < num_out; i++) {
 		unsigned int argsize = args->out_args[i].size;
@@ -885,6 +891,16 @@ static void virtio_fs_requests_done_work(struct work_struct *work)
 		virtqueue_disable_cb(vq);
 
 		while ((req = virtqueue_get_buf(vq, &len)) != NULL) {
+			if (test_bit(FR_ISREPLY, &req->flags) && req->argbuf) {
+				unsigned int num_in;
+				unsigned int in_len;
+
+				num_in = req->args->in_numargs - req->args->in_pages;
+				in_len = fuse_len_args(num_in,
+					(struct fuse_arg *)req->args->in_args);
+				memcpy(&req->out.h, req->argbuf + in_len,
+				       sizeof(req->out.h));
+			}
 			if (!virtio_fs_verify_response(req, len)) {
 				req->out.h.error = -EIO;
 				req->out.h.len = sizeof(struct fuse_out_header);
@@ -1370,10 +1386,11 @@ static unsigned int sg_count_fuse_req(struct fuse_req *req)
 	if (!test_bit(FR_ISREPLY, &req->flags))
 		return total_sgs;
 
-	total_sgs += 1 /* fuse_out_header */;
-
-	if (args->out_numargs - args->out_pages)
-		total_sgs += 1;
+	/*
+	 * Reply header and non-page out args are mapped together so they
+	 * cannot occupy two DMA_FROM_DEVICE mappings that share a cache line.
+	 */
+	total_sgs += 1;
 
 	if (args->out_pages) {
 		size = args->out_args[args->out_numargs - 1].size;
@@ -1411,13 +1428,14 @@ static unsigned int sg_init_fuse_args(struct scatterlist *sg,
 				      unsigned int numargs,
 				      bool argpages,
 				      void *argbuf,
+				      unsigned int hdr_len,
 				      unsigned int *len_used)
 {
 	struct fuse_args_pages *ap = container_of(req->args, typeof(*ap), args);
 	unsigned int total_sgs = 0;
 	unsigned int len;
 
-	len = fuse_len_args(numargs - argpages, args);
+	len = hdr_len + fuse_len_args(numargs - argpages, args);
 	if (len)
 		sg_init_one(&sg[total_sgs++], argbuf, len);
 
@@ -1475,16 +1493,15 @@ static int virtio_fs_enqueue_req(struct virtio_fs_vq *fsvq,
 	out_sgs += sg_init_fuse_args(&sg[out_sgs], req,
 				     (struct fuse_arg *)args->in_args,
 				     args->in_numargs, args->in_pages,
-				     req->argbuf, &argbuf_used);
+				     req->argbuf, 0, &argbuf_used);
 
 	/* Reply elements */
 	if (test_bit(FR_ISREPLY, &req->flags)) {
-		sg_init_one(&sg[out_sgs + in_sgs++],
-			    &req->out.h, sizeof(req->out.h));
 		in_sgs += sg_init_fuse_args(&sg[out_sgs + in_sgs], req,
 					    args->out_args, args->out_numargs,
 					    args->out_pages,
-					    req->argbuf + argbuf_used, NULL);
+					    req->argbuf + argbuf_used,
+					    sizeof(req->out.h), NULL);
 	}
 
 	WARN_ON(out_sgs + in_sgs != total_sgs);
-- 
2.34.1

